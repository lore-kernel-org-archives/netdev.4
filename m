Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445812;
	b=AD7vMK51ispLecvb3euA3lWYcu2Cv9d3uPUY5wUoLbIylQhJnMogXbBgX0C+UhSCkBX5
	 6YoKcxJG2t6Myq/CM4poIqi1yUt+bOsOwuxrHz/3QxiOAmkz+Qm7aVz04Wd9u16UV1C+H
	 rvdEXmDLCYqk3h99y/yu9J9y8fmNbJ41yhsB7/hqgIkj8FNJyFgqB7z1Q3WojCTDOSHNj
	 BkIIQ6aol5u+4uqNsiMeoXv3XRfVlm7ERH0Vj/5AW8SDCCMFIJasW62DlBtgg9XMvzfoP
	 SRjHxJ62AZv/VL3SrPAX4LIFnVE2f9pHoOc3oT7NqT2cGe7oKEfR+clUxXRrfepoXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7596/uWEFowEWQRw0jCOTp00nHJUCZ5yw4Iye5bUj74=;
	b=EBinGfGLv/Zh1e/ynkStorcyhM6Cvc/9Qg3NygDdwAETXR0Kcf92GioZBdH/zcUxrR6B
	 iplr3CoeR5bm0UZLHr6S2qxXQMB3SVmSOx+bv+3ADvoCLMDENy8eSPaMAD2l1aeA5q7wS
	 VfgyY2v3JwiqAkekrOXXxQ8C7kHUA9yQo1DsIa/WpKsAkFnAWJwA2GFBD4bd5xKmtnd0l
	 4+N2pZCbfzMKgHVwipp3bnQH3hYSpB+JoosU2tFobAgI2zZ70lRisNX2CJmw3rwG8jHxL
	 uK3rrpExjvOjoRprjQFmON7+vir7fWFfcPGa4BXp1KQ0b0sLKbvx0NEuQCp6l9kvpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVdQeeEF;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21CF606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVdQeeEF
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c9138f7edso237841485a.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445811; x=1798050611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7596/uWEFowEWQRw0jCOTp00nHJUCZ5yw4Iye5bUj74=;
        b=rVdQeeEFKvxlX+Rj/OFG7T7Xu0a/n7rcKCBln8zmfBApHlZXHi6z5pAk8VJ3rUbuc9
         6mZ+Ko+pKEWBpRUruKtSHmgx1rhYPiL5OxNAwF1AkwLuKxK0aUd9MURCRAv7Mg2PHZsX
         XzuIh9Q93uFV5QpnMSJRQM5R2QMJfi/X7dY4uuPXpF6Qnk7UAnSDxjSLZpIBG8dLfmgd
         xW9qvR0Q7m6i4LBtQlSMQPFIoBC2UEe2W/nEBAQP0kcDnAj2Jpbc2rpZy5bXamRN3biI
         IrGfBH040I/igKiMSgYekIHaSnjN0CV9WQBsPGBKlLdBjIxbk+DIXdu1nncx0fJD1ZtS
         t2/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445811; x=1798050611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7596/uWEFowEWQRw0jCOTp00nHJUCZ5yw4Iye5bUj74=;
        b=UoU0tnsoPCCDEeqbtQL/ndO3JC0Li/IViqOGm4/lPygsY+SHnROIBkRvh0wMM2I8wP
         S6fMSpfPg/QMQ1jdeLRwRepzvtcSipNyEYerP1SF92ZdVyiFMeKOjTxztVB8jHbO8ahW
         wFf0MK/ySmoBoTn1HAy3rC97Sq20u3+JSNiQc/9OSPSo6afx5RTiV31nqGb4JffTUVhn
         XHjIufZHrW2I9AvGgMFP2rrUdezI0HAYnY4eCnNHVe7t5P1rwi+1zam/3LySfOOZo7uJ
         y2prZRcZM6GNeYz6+XrUcvqxGE57aGxboFTuskVJMuNo5mSN7C0ZDhS48H5l2gk3tt+2
         dWhA==
X-Gm-Message-State: AB4q+uEDucecrUoVSQDBooFeIw6lknX6nokroy9ddkrfSWLs4Gb9B1oQ
	dF+zrclCc9wcX4vv6hYJvfpxvCycC5czIQcgF0cvUSSOWfQpcrK3SOAEsdQNjM8bkn0bcEEO
X-Gm-Gg: AZFdTZeAd019pRPVw3U8owt2rcBRSomF2va6QIvdzyzzJ3MKB5ZJmsFgMNiXKL9ccTF
	QX4RN2gx1Fzf/kZWRUxEY+06+mhK1d2Ah8YHCtumq4jEexngaVijXGGJnUsa9lrXDURzlvNv7X4
	kxiDXFFxLPD9waIwN46aPJCu0u/C1eiC/uqK+OocsmZYFEkgQSy4RnBbzaQvlGfNFt16/JNZWvN
	nBm9VoLv4UdgDrXy66NBbXhaA3FIItX9kmwg4KOePDNY9M3Cjmd/Jpti1yuE7jvMByv9vtR9dz1
	EL/ti1BQ+Pr+FnERrQ3AR+32zBa/NOrqQldls5VwElFIGXlvDnRP2X/66kHb+Cyg2YZU+ybx/Rv
	f27YMp9JSZdOO1zD0jJSYwNduE8B0ksRyAdl0wVB6S9EjFJdfD8thEeiy9OxdofCqpG3jjYsQF7
	FGPqAKXbkiafyl6kFUYDjpHGEILjDMlaq1qqz6pVhQe7dKwDhs8V9ranZXTKYVwvUZO8KmG/PDs
	uWHtTb8VI/kaIghImBkhg1EI1UmWIAqTu63yNO2vez6DDxpmhePfjUgaa5WLWqZHeEydgfdD38y
	DnNECn9VzfyQhtSJMe71qVrq2K6v9vr+IewHzSHGF1om+b2pC71fO+6pu/udsNGusegHHUNs/fk
	CNJM87KDjDYr9EMSqVIoWnbb9Fw==
X-Received: by 2002:a05:620a:a2d7:10b0:94c:a194:bf1 with SMTP id af79cd13be357-94d7fe4f22amr383268885a.23.1797445810450;
        Wed, 16 Dec 2026 10:30:10 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bdb88sm24120026d6.6.2026.12.16.10.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:30:09 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 0/6] net: mctp: serial: fix RX/TX state handling and KUnit sentinel
Date: Wed, 16 Dec 2026 21:30:01 +0300
Message-ID: <20261216183007.55-1-ndokutovich@gmail.com>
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
- A malformed frame leaves rxpos stale after STATE_ERR, so following
  frames fail to parse. Reset rxpos when starting a new header from
  STATE_IDLE.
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
  accounting, negative write recovery, stats and queue wakeup.

Patch 1 was triggered by KASAN during KUnit boot; patches 2-5 were
discovered by an AI code review agent inspecting
drivers/net/mctp/mctp-serial.c and validated with both the QEMU pty
harness and the new KUnit tests in patch 6.

Tested on 7.4-rc6 (4ec72f133408) with KASAN, CONFIG_MCTP_SERIAL=y,
CONFIG_KUNIT=y, CONFIG_MCTP_TEST=y and CONFIG_MCTP_SERIAL_TEST=y; the
patches are rebased onto 7.4-rc7 (0c2bc7e77f8a):

  KUnit filter mctp*: mctp_serial 5/5 (11 chunk params + 4 TX tests),
  mctp-sock 5/5, mctp-route 28/28, KASAN=0, WARNING=0.

  The four TX tests fail on the unpatched tree and pass after patches
  3-5.

  QEMU pty harness: a malformed frame followed by a valid frame recovers
  and delivers the valid frame; pty backpressure stalls TX and draining
  the pty resumes transmission.

Nikolai Dokutovich (6):
  net: mctp: serial: terminate the KUnit test case array
  net: mctp: serial: reset rx position when starting a frame
  net: mctp: serial: fix tx state transitions after partial writes
  net: mctp: serial: handle tx backpressure without failing the frame
  net: mctp: serial: recover from tx write errors
  net: mctp: serial: add KUnit tests for tx write handling

 drivers/net/mctp/mctp-serial.c | 336 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 321 insertions(+), 15 deletions(-)

--
2.43.0
