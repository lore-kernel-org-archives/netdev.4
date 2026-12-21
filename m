Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877564;
	b=ykwUMli8sOKq4cfTW6rEopcQ17PJREInoD5ztQpMA/ySj+AbKx+dPMrcCVorUORWqnNn
	 jW3B5tRaIQF0sejrIpdlfoLU6RQltsZGJLLVIWgDbZZvTUKj5DJXkdqBkhVOsPcp3jpxd
	 WSA//STun9nINZsuPOeQ4HE5A7e4+xxc/k3dGBBWbkgJdzQud7QiaqzbVA2DrCjLhtAyl
	 I5lZvkEo4N+sZxm5ci//BL/tlhLkVfjp4d7Oh6gqdGji+Pf1DuN/QMTDJn51SVNrdRb4y
	 4ckS/1Q8C5YRJamfVkm46kWNQjxqniVVr3mqjrMeNnMyrJ5JjfyJfF6i0xglp8CL35w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sSh733iSV0NDi9ZbMVDq1+vUHjrJlR4Xy6SMzDSbVYY=;
	b=BviByXEYRUOee8zP8092UXYGRIszB4fxkrALO2Roz/6HRuf9erHPxHkB/H6Ls2eldEPZ
	 naYQrlokmclLxirIQOJOf3iUU4RkNefaMY2RM3r7dYMWpMfn2vyiX78yj2gSR7nymqNSh
	 Bgd5DPPagZoiLdEHR5vYFaMWY4MFGZXpW+82NB1CFLmJ2gSQ0ROmAl4Z0I/vy6b8fcwBq
	 N+KYGHgoXyrZYXoKS6vWZiyFjhOSy3Sa+1txp5NYoCJX1ub2kwhllr+HF0mFMmTX/bV9Q
	 I4NjYZEFdpOhNJhkuafBwvaQd51Pr3+3TDcY8aauUra5yk85PL1Ul16h/SQOruORf2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G51e8muX;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0943F606F9F6
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0943F606F9F6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G51e8muX
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c95320a9fso567257785a.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877563; x=1798482363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSh733iSV0NDi9ZbMVDq1+vUHjrJlR4Xy6SMzDSbVYY=;
        b=G51e8muXD/hgPQbgOtk9VgobB2a01zhEtFhNvIb/O4D9L1qOeURByjU/9IhF3M7Kbp
         fS3APR5flf0eA6kPqb5nyYSpiJRGquWNwFSDtdKkayQxFwoZxnlV9kFQFPs0mVVD54aW
         +JLw90urp1EcKX4eJQ9ohsGK8SfAijN1J5HVemWaKSGOFDlQQnJuoQ6Rst4Cp+EorIjh
         2qd+/AEgFIvxiDSAuz7WAr16olx+eVCoynBAmwXFirhp2Oldd6g1n5RaWSxnxDK48X3B
         lywpRGc5etiapA+EPVA7DINwVKiKHm3p2Sl3MV+NMZteWHSlMqI2c0Nsrm6HS8eQbAAW
         NhyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877563; x=1798482363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSh733iSV0NDi9ZbMVDq1+vUHjrJlR4Xy6SMzDSbVYY=;
        b=YV2XEwXhyUZKmSCbwbnTdnLx7xfggbb+QOC28i3mdm8ghgdJczQgMRPx95EBY8me3H
         7hO11JWwFfMy9L/D2eAK+1TndhmwHwMaS9kwSVnVQC46FB9rEKFsCnf1/+4A1sJnK8LC
         03RmZUR1PNO6vLo2k5/qr5YNYkS4jKBr5O9lJBmbKtr9pLfmeDu6b/XlleZa2r6pRcUg
         CY0xUp9ISLQLVoqJusWOXPd8wQz28j29Itxij5SmdtU/35Mm3O5bgqUYSqEmhbc8kRKR
         zBaO05RQvqVefpqRM64oKMqEAxObkbWZlZzy8DyCizvIxKotrWXwArLTfscS0WoZyQsE
         iXCw==
X-Gm-Message-State: AB4q+uH8SiujnVNUO2BHtiWIYbHSYChsjJ6YSoutxyltAz1Kw+ceiQYu
	kB5yygslgPtEcdZizTe+cu2IPcZhNqg6NYObo4JdkeTYZgpasYueYsPa1H59fe0E57M=
X-Gm-Gg: AZFdTZe2QQ3v7x6n4LNlPXRZTNllEogP6oaeLqOx8/XalzbxLgJ1/7pp6jGl0tQymDJ
	H3nL5iZcKQwjOvjreGrgNG7SOSGEkK+yPLOW79tuaywCdW3aHFVKgLAl/jg4RpvUiUX2VlVwvsq
	8tQAFbz+eHzNpzQAvyeWH+KX1kdb6oDyzilZBDHqNucazyPVXwT6wQbgS0d0fPFZ9z3YfjFbZzZ
	RKd3pCAuSclWGdmtPCDqRyOyKu/3TYlhfFkuhajQNJS+O4v6L+uydfnizrkOxppWDv8oSLxM5Fa
	8ouuFzcdBNUbu8VQSW8tMQ/UHp7Sv/gQwYHclEdQAnKeDJ1P/DFLQyq+surRmqo/AD774pv0bGi
	eo8eFUMSeqtw02ZhAQwml/WamfZtI3c/smiXJ04lUWZi9J0fm99xRCHJGXa8KoVokyKeATn9DtJ
	mHVVyawh+wIzII6oSDHYNjr6gbiH/jOmGlhWcMomUtbwVXG4Drab98nLfo8pFhBLkdsrOWyxHTp
	cKiVnzDeCXFzmX4qCIqoQ54jGQ1aUgIwizg/XtsT553aDIU2DN/WZKPlvPiCfiPNRO7RO+iHrWh
	30sy/qlTOv4HcKVaL3xS4/mA05mVmbqInuxMOMpbCedc2iuDclb2xbVoaba0jKW/m3u3oC2Nyfm
	R0f/Ogdv7KHeDki6wnP5d6xhaIwQd0HYDBamSudon0xlEphc=
X-Received: by 2002:a05:620a:29c9:b0:94c:8f72:5c3c with SMTP id af79cd13be357-9520aaeb67emr1469717185a.23.1797877562653;
        Mon, 21 Dec 2026 10:26:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm608777385a.25.2026.12.21.10.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 0/6] net: mctp: serial: fix RX/TX state handling and KUnit sentinel
Date: Mon, 21 Dec 2026 21:25:54 +0300
Message-ID: <20261221182600.50250-1-ndokutovich@gmail.com>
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

This series fixes several independent problems in the MCTP serial
transport and its KUnit tests:

- mctp_serial_test_cases[] lacks the terminating {} sentinel. With
  CONFIG_MCTP_SERIAL_TEST=y and KUnit enabled, KASAN reports a
  global-out-of-bounds read in kunit_filter_suites() and
  kunit_debugfs_create_suite().
- A malformed frame leaves the RX parser out of sync: STATE_ERR consumes
  the opening BYTE_FRAME of the next frame, and unescaped BYTE_FRAME
  delimiters in header/data/escape states can be swallowed as payload.
  Treat any unescaped BYTE_FRAME outside STATE_TRAILER as a delimiter:
  abort the current frame and start a new header with rxpos = 1. The two
  raw FCS bytes in STATE_TRAILER may legitimately contain 0x7e, so that
  state and its closing delimiter remain handled by
  mctp_serial_push_trailer(). Repeated delimiters and frames following
  aborts in header/data/escape recover cleanly; a frame truncated inside
  the raw-FCS trailer keeps the existing wire-format ambiguity.
- Short tty writes leave the TX state machine in the wrong state:
  STATE_START restarts the header from byte 0, and STATE_ESCAPE does not
  return to STATE_DATA when payload remains.
- A zero-length tty write is backpressure, not a fatal error; preserve
  the state and partial progress and update the escape-byte FCS once it
  has been accepted.
- A negative tty write left STATE_ERR unfinished, keeping the queue
  stopped and TTY_DO_WRITE_WAKEUP set. Complete STATE_ERR like
  STATE_DONE (count tx_errors, clear the wakeup bit, reset to IDLE and
  wake the queue) and ignore stray idle wakeups.
- Add mock-tty KUnit tests for the TX state machine covering partial
  header writes, partial escaped bytes, zero-length write retry with FCS
  accounting, negative write recovery, stats and queue wakeup. The mock
  netdev uses stub netdev ops so registering it cannot expose
  mctp_serial_tx(), and mock_set_frame() stops the queue before updating
  state under dev->lock.

Changes in v2 (Sashiko review of v1):
- Patch 2: handle unescaped BYTE_FRAME as a delimiter outside
  STATE_TRAILER instead of resetting rxpos only in STATE_IDLE; fixes
  swallowing the next frame's opening flag and repeated delimiter
  mis-sync while preserving raw 0x7e bytes in the FCS.  Add a KUnit test
  for a raw 0x7e FCS byte, aborted-frame recovery and repeated delimiters.
  STATE_TRAILER raw-FCS bytes are preserved; a truncated trailer remains
  ambiguous by format design (covered by a boundary test).
- Patch 5: reword commit message to describe the permanent TX queue stall
  (the WARN_ON path was not reachable), and set TTY_DO_WRITE_WAKEUP under
  dev->lock while publishing STATE_START in mctp_serial_tx() to close the
  pending-work wakeup-bit race.
- Patch 6: use stub netdev ops for the KUnit test device, stop the queue
  before updating state under dev->lock, record a mock overflow flag
  instead of calling KUNIT_FAIL() in atomic context, and add RX delivery
  plus truncated-trailer boundary tests.

Patch 1 was triggered by KASAN during KUnit boot; patches 2-5 were found
while reviewing drivers/net/mctp/mctp-serial.c; patch 2 has its own RX
KUnit test and patch 6 adds the TX KUnit tests.

Tested on 7.4-rc7 (0c2bc7e77f8a) with CONFIG_MCTP_SERIAL=y,
CONFIG_KUNIT=y, CONFIG_MCTP_TEST=y and CONFIG_MCTP_SERIAL_TEST=y
(kernel 7.4.0-rc7-00006-gb142397bf3ed #33):

  KUnit filter mctp*: mctp_serial pass:7 fail:0 (11 chunk params + 2 RX +
  4 TX), mctp-sock 5/5, mctp-route 23/23; KASAN=0, WARNING=0, BUG=0.

Link: https://lore.kernel.org/all/20261216183007.55-1-ndokutovich@gmail.com/

Nikolai Dokutovich (6):
  net: mctp: serial: terminate the KUnit test case array
  net: mctp: serial: reset rx position when starting a frame
  net: mctp: serial: fix tx state transitions after partial writes
  net: mctp: serial: handle tx backpressure without failing the frame
  net: mctp: serial: recover from tx write errors
  net: mctp: serial: add KUnit tests for rx/tx handling

 drivers/net/mctp/mctp-serial.c | 444 +++++++++++++++++++++++++++++++--
 1 file changed, 422 insertions(+), 22 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0

