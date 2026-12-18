Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617427;
	b=2ysyQk1xvBPDwZqs7EedfAwNYEXM0HDYCz4Ftyszqd21JY5eihd4bibNpDOY17oFRbLz
	 QEM8qvLvP7QWbOGYEqXys8L8Bfvxp41AMFcyRr8vtpog16F7Ro6dguGlBewIk7mC0rOsz
	 qeXYuwzHelrkYneuzIqZsJS675O0s9/KwlbcntDQeEkzvQilI3KFo1sgLEKTBWskfEfaK
	 6SqnVvowUERxxZ06AToXraFj7BHI+c3PNTu9h/7yPLFFFntNMTxoMp0UTyaF4z8iV8/xd
	 1JUm4SAlz65Tsje+bKGADnz5hFo98ZvLRQdxACqOcGrsWaZXI1COiAu1Md+d7Z26Rpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
	b=qit33IWvHXONA6ms51nc2ddqHr97pXY4jbXeU/EhGtBcZw0oCQ1YGN4EfrKlZUXxymqG
	 S3Oxg19JYVAByMb5tMPuk8w0BLuZLMo+FvccAPg9c2Sw6MFvoykYhaHkrTdgWQtkySTyB
	 3SFdt5n3q36HREMJ+Qr68t78sht4UPgbFIdqjBkhfztTlfrNkGlMrFtuGtvHyk+kKmi4J
	 ipuU4rlCS7NmwqvSnhOdVruNYzaBi/ISQak7+Y2fIXbGnGNTQIWEYASUebEThMCme6i3Y
	 RrXBdAKscgIOPcRcJCPAkD2+FODuBexSYXb5SKcVkUV7D9EEIr4lo3OsHvhUxl481Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzQ2cLk8;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F595606A686
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F595606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzQ2cLk8
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d253bb28so20092656d6.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617426; x=1798222226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
        b=IzQ2cLk8rhwuSNy9aimMxEKpF+2VTIqfz3s5zNvjrcRzJCSrCJrroA5yJeEjlEQGtB
         ET2DvSz4VIBFmSu0iqfUEKtfyNLF7JbeI7hyYLgCT3jRCo0fdVPoOKmEeSq3dHz5a19S
         Au8WHudBN0mtAwhS9EwnrbVZPjVYHYDneh0yOOCNH94rR7Laf1OUGKi8LTCpdE3Narqt
         FVUW9+2CZEdEfPgraDYDUFao0pFFU/gVnZSkkVyd1I+RdRNPgwHg6dbqFtkpsBKGS/lR
         wBQx53VZQ5qwq9tokHkgkbutbW2iJ1FxG/GJAVlaAcmJUTksKpVsJBu8BuMjMEyWzp2U
         KRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617426; x=1798222226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzrBBojmxcV8uTvhKMI8CXDyUJLe9t+cWiN154CrGxk=;
        b=EKE+mJB6I/usI6T9unMiqtVIpHzUfuWcV037Ifs9X4D6mnNs23WfYMdq5bIRpbfvJK
         mAQ3XecpCf5uoqXWoU/N/DIy5jbuqGOESWdSU3lzbxY+0GmHdW1gOKmk44htSvmDVw4S
         TzLxwCqitBtnzsGpj5fH7Flanh05DLMpY4kq2/rkOcssLKVMYKcYRCKx85nIuhnKe5gU
         UnM1vYcSfjZsxeNKkco6SJqXd3hH2AcFkGGUr/MDk9GwErX4IVzDXL1O/8sXAyVKq34D
         eKr0r6ZlWEeXkgiQnccEq43UUUIsOQEfRXT8+Xzn+UFbQLa8nXBKTxdCBcztktLbcwAz
         MNTA==
X-Forwarded-Encrypted: i=1; AL+hErFEHSagJTKdxx0Z1eLAXWROvaQ+qBG/Zmh2EIDnpPaARUSE+AZNfwZZw3b6iLpr2ADqh72F65o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHHL+rV4K4PF3Ln4CNBkt3N4BN1YVBTZYfZ7e6BQl1IpXaYeog
	7ciY6JR7904DDn2vnb+l/cVIBb0dEMbJJCGA+dubRnOFKVhQWYjO5uI6
X-Gm-Gg: AZFdTZda2NtZxtD5Ts5LSUhYqwGbVWCI0Y0NJJW9C3O0ksYswmWLuvmWepUVQRXqfpD
	bfhevh+NcFk8/3iRroGstgFcRyivpqZ18F6SB5LvtN/ksqG5//i79AtmyZ3TKiYJYsMbE9d/WTm
	f893PzWRnb33Da1f1R65gf197oMrrgXcfz4icBA2gMKKdBOGc8YlzlUuqUZFI2yZZsbu76Zt9KM
	MNwKFl96Tok7TvTNFzBjdV3mbrazjOYEE01WodrlMpHQu4g2+RKrzdQ/mw23fqVC5L6yUazkuIY
	r26rowjauJ2eMnJS/tRGYXuUxZKnEdN4gKR3mqnjENcdesaX8Z4RZtN3AES6ruhkPdKKLliGGj2
	MBZs7NpOF1WKpKNRZ3crGYKGTuI/ot6G3t+NEQt36z31VhWve+p53c39FYvlKI1IxYg0FX/rpeP
	BBBDDR3jw4/Upyu1TxbbJZ+dFZhN6DpgmLgHsT8bACQSFcGv76c4ue8F4Bto3taDQNNeYkvtggz
	AON0Lo9sCsjOwPMWH3+Url579CHXLb0G7ZDVr8svV+h+ohShbylGP0V32t+czvAd+ub0+C1dYGE
	cDw3i7YzgDDpzArqapX8uJnktTz9SD7c0v9CejTuDLdns91OcbDbSB8ywnO/tMgwoTUCaPnc4Nt
	UrmC0ywZDNp8wGzFnsBaVrVwZQgg=
X-Received: by 2002:a05:6214:5683:b0:924:5b4e:7124 with SMTP id 6a1803df08f44-9245b4e74cbmr85512356d6.39.1797617426289;
        Fri, 18 Dec 2026 10:10:26 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd3c9sm74762716d6.22.2026.12.18.10.10.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] io_uring: fix mmap offset collisions for large zcrx and pbuf ids
Date: Fri, 18 Dec 2026 21:10:21 +0300
Message-ID: <20261218181023.118-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The two patches fix mmap offset encoding and decoding for large zcrx ifq
IDs and provided-buffer bgids.  Both ID fields start at bit 16 and
overlap the region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx
offset returned by the kernel fails with -EINVAL (and some larger IDs
decode as another region type), while for pbuf some bgids fail mmap()
and others alias a lower ring.

Patch 1 preserves the existing zcrx offsets for IDs 0..2047 and moves
the upper bits above bit 31, leaving bit 31 free for PBUF_RING.  For
kernel-allocated refill regions on native 32-bit kernels, IDs are capped
to the legacy range because the mmap_offset handoff is unsigned long on
32-bit; compat rings on 64-bit kernels are capped at 0x7fffff, the
largest ID whose encoded byte offset fits a 32-bit page offset in
mmap2(); user regions and imports keep the full ID range.  Patch 2
depends on patch 1 and decodes PBUF_RING directly from bit 31 plus 15
bgid bits, rejecting IOU_PBUF_RING_MMAP bgids that cannot be represented.

Compatibility:
- zcrx IDs 0..2047 keep their existing mmap offsets.
- pbuf bgids 2048..32767 now map instead of failing or aliasing a lower
  ring; IOU_PBUF_RING_MMAP registrations with bgid > 32767 now fail with
  -EINVAL instead of aliasing, while userspace-backed rings are not
  restricted.
- On native 32-bit kernels, kernel-allocated zcrx refill-region IDs stop
  at 2047; on compat rings on 64-bit kernels they stop at 0x7fffff.
  Registration beyond those limits fails cleanly instead of handing out
  a truncated offset.  User regions and imports keep the full ID range.

Tested on x86-64 under KASAN on the final series build with raw io_uring
probes; native 32-bit and compat ID caps were not runtime-tested and
follow from the unsigned long mmap_offset handoff and the 32-bit mmap2
page-offset bound:
- zcrx IDs 2048/2049 failed mmap() before the fix and map at
  0x130000000/0x130010000 after it.
- pbuf bgid 2048/32767 failed mmap() and bgid 32768 aliased bgid 0
  before the fix; after it 2048/32767 map and bgid 32768 registration is
  rejected.

The series applies cleanly on the stated base and checkpatch --strict is
clean on both patches.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset decoding for large pbuf bgids

 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             | 31 +++++++++++++++++++++++++------
 io_uring/memmap.h             | 10 ++++++++++
 io_uring/zcrx.c               | 22 ++++++++++++++++++++--
 5 files changed, 60 insertions(+), 9 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0

