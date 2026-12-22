"""Check the I00 bench fixtures, without importing the RTL or firmware codec."""

import json
from binascii import crc_hqx
from pathlib import Path


def crc(frame):
    return crc_hqx(frame[1:-2], 0xFFFF).to_bytes(2, "big")


def verdict(frame, op, length, aux_count=None):
    if len(frame) < 7:
        return "truncated"
    for offset, expected, reason in (
        (0, 0xA5, "sync"), (1, 1, "version"), (2, op, "opcode"), (3, 0, "address")
    ):
        if frame[offset] != expected:
            return reason
    if frame[4] != length or len(frame) > length + 7:
        return "length"
    if len(frame) < length + 7:
        return "truncated"
    if frame[-2:] != crc(frame):
        return "crc"
    if aux_count is not None and frame[-3 - 3 * aux_count] != aux_count:
        return "aux_count"
    return "ok"


def words(node, base, count):
    return [base + 256 * node + index for index in range(count)]


def decode_words(data):
    return [int.from_bytes(data[i:i + 3], "big") for i in range(0, len(data), 3)]


def check_header_rejections(frame, op, length):
    for index, reason in ((1, "version"), (2, "opcode"), (3, "address"), (4, "length")):
        altered = bytearray(frame)
        altered[index] ^= 1
        altered[-2:] = crc(altered)
        assert verdict(altered, op, length) == reason
    corrupt = bytearray(frame)
    corrupt[-1] ^= 1
    assert verdict(corrupt, op, length) == "crc"
    assert verdict(frame[:-1], op, length) == "truncated"


def check_eeg(frame, channel_count, aux_count):
    length = 6 + 3 * (channel_count + aux_count)
    assert verdict(frame, 0x81, length, aux_count) == "ok"
    aux_offset = 10 + 3 * channel_count
    assert frame[5:10] == bytes.fromhex("00 00 00 00 01")
    assert decode_words(frame[10:aux_offset]) == words(0, 0x100000, channel_count)
    assert frame[aux_offset] == aux_count
    assert decode_words(frame[aux_offset + 1:-2]) == words(0, 0xA00000, aux_count)

    check_header_rejections(frame, 0x81, length)
    corrupt = bytearray(frame)
    corrupt[10] ^= 1
    assert verdict(corrupt, 0x81, length) == "crc"
    altered_aux = bytearray(frame)
    altered_aux[aux_offset] = 0
    altered_aux[-2:] = crc(altered_aux)
    assert verdict(altered_aux, 0x81, length, aux_count) == "aux_count"


def check_publication(profile):
    count, channels, aux = (profile[key] for key in ("nodes", "channels", "aux"))
    readings = [word for node in range(count) for word in words(node, 0x100000, channels)]
    status = [word for node in range(count) for word in words(node, 0xA00000, aux)]
    assert len(readings) == 64 and len(status) == 8
    assert (readings[0], readings[-1]) == (0x100000, int(profile["last_channel"], 16))
    assert (status[0], status[-1]) == (0xA00000, int(profile["last_status"], 16))
    assert (1 << count) - 1 == int(profile["nominal_mask"], 16)
    silent_mask = ((1 << count) - 1) & ~(1 << 1)
    assert silent_mask == int(profile["silent_node_1_mask"], 16)


def main():
    fixture_path = Path(__file__).with_name("vectors") / "contract_i00.json"
    fixture = json.loads(fixture_path.read_text(encoding="utf-8"))
    queries = {name: bytes.fromhex(fixture[name]) for name in
               ("eeg_query", "metadata_query", "metadata_reply")}
    assert crc_hqx(b"123456789", 0xFFFF) == 0x29B1
    assert verdict(queries["eeg_query"], 1, 0) == "ok"
    check_header_rejections(queries["eeg_query"], 1, 0)
    assert verdict(queries["metadata_query"], 2, 0) == "ok"
    assert verdict(queries["metadata_reply"], 0x82, 3) == "ok"
    assert queries["metadata_reply"][5:-2] == bytes.fromhex("12 34 01")
    profiles = fixture["profiles"]
    for name, profile in profiles.items():
        eeg = bytes.fromhex(profile["eeg_frame"])
        check_eeg(eeg, profile["channels"], profile["aux"])
        check_publication(profile)
        print(f"Perfil {name}: {len(eeg)} bytes, campos e CRC conferidos; mapa de 64 canais e 8 status")

    guard, setup, turnaround, validation = 32, 4, 8, 4
    control = setup + turnaround + validation
    for name, sps, enable, nominal, reserved, margin in fixture["budget_cases"]["rows"]:
        profile = profiles[name]
        window = 2_048_000 // sps
        query_cycles = 8 * len(queries["eeg_query"]) * enable
        reply_cycles = 8 * len(bytes.fromhex(profile["eeg_frame"])) * enable
        slot = query_cycles + reply_cycles + control
        assert profile["nodes"] * slot == nominal
        assert nominal + slot + guard == reserved and window - reserved == margin
        deadline = window - guard
        assert (nominal + slot <= deadline) == (margin >= 0)
        if sps == 500 and enable == 1:
            last_reply_bit = setup + query_cycles + turnaround + reply_cycles - 1
            assert last_reply_bit == {"A": 603, "B": 387}[name] == slot - 5
            latest_retry = {"A": 3456, "B": 3672}[name]
            assert latest_retry + slot <= deadline < latest_retry + 1 + slot
        print(f"Perfil {name}, {sps} SPS, D={enable}: {nominal} nominal, {reserved} com reserva, folga {margin}")

    metadata_slot = 8 * (len(queries["metadata_query"]) + len(queries["metadata_reply"])) + control
    assert 3912 + metadata_slot <= 4096 - guard < 3913 + metadata_slot


if __name__ == "__main__":
    main()
