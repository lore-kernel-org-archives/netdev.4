Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863782;
	b=ppcu1s7bWShgBxpAN0TJToDBYWjREp3OomG5UYCdBFaU+hL3X5gdSJ7I2DT000BqXYZw
	 i47y1WLVCsveFoaZJ6O0y3nWtm+tGCAUM9juQZgKPpRtZXJfZYYZS4OBC9To59+Tyy3eb
	 Ybcip96Ay62WnpK49xHR3+cSD53fxOTXcC93UHV01a4r9z6QKPpd6+3t7sqGSgpgp03yM
	 LHIBz7dXsmfJ5+8Gw28R32gzUZvhdDGLVFAzdKvFb+Xku3Ep05tMM8+gJqjS5Ope+smVU
	 xrhbUb+1YZf4Zo+HEHk+I3dYBaMdod4g4H5YINiwpBneBMKGEbFLviWHEjPNPJSNa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wVBWK4eIVwP7hkWEf/h05V3EMvMAkeCR6m8gO9BVHo0=;
	b=JF0a+8p/AJeIvW/IDppxs1cW+FAiu284dWVlFUtKkpCe7EUI+wGEyP5V56hWQwjbtYKy
	 2DzIlklVA6sj5XTCilqLWERsZ9R+HTW4wlT0SKFfLdRGkZZfmsNSzZqXg8ybot7RyE5H3
	 PtX1UGzhn5HOkJ3V81Wxtzf4ZdPdAAM9DkjzyrHSgmDUSyY+2QA1nsnjQhGsIFk0Sn6il
	 f1QdB9z1t3qtHg+3IqLnFxHi/3YD8DBz/bXEcgGPGzLkykwYAcRvoOH6q1O8g/XVrtnJ6
	 TYD0CrG9FbjFijiMf2gELkl5MnQ1Pr+CDR3Cu9f8LaoMICoQO7YcF9FrUaX4KkAe+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6norGW6;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80104606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80104606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6norGW6
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso2180930a91.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863782; x=1798468582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wVBWK4eIVwP7hkWEf/h05V3EMvMAkeCR6m8gO9BVHo0=;
        b=F6norGW6HoBTkEACHPCgK4rX4WWwRU+OBHhQcg2xIronF/8v0+URP5oynyR6EqDK1Y
         5KZ8jz5SS8h+SNEz5COvcFdz6GuEWmpenxnRgpf3I1qLkmzSuXFPpOwWE1Y7AuIXd0cE
         I+xzw2w1zxyJCFI0J0NcsVnNFuJym1+KCsXBo2PPVC0MXi3pgVaXZZFCygWWPNFUOlMD
         5hsAZAcsqgsiDgimXcqiR3HvC2s4io9zK/5+Bpm+SlrCEoJbrXgydQmSULcam51TZ/rv
         jJKK0RNks7V9hNTQBZsdA7F+9mQNEAV2MCuqvldIWh2Gc24hkUIWHCDMgzlXviXOL6cg
         2dJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863782; x=1798468582;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wVBWK4eIVwP7hkWEf/h05V3EMvMAkeCR6m8gO9BVHo0=;
        b=m5iOEinj0O46zZRFWLibjuJmj0j8wcUNHJkWYAD1gQ9G1bN0F6SI7yKJc0NPiAy2qj
         F/mWFF+hymkTXAD04xu8inAB7mdGC7V7biTg+VDTLCgY6bHBr+CWyskok+0V6h+RyENm
         Y7k+Q6rY8EDmFebD1h8/+wGcJ8nsktODo0cEA497DSxGCnWiXfKog4ADN6/6WWhy6+LW
         ICSk5zdCPpaYMGxslVXrL2qnfz1igNxlQqXLtbEE3nhNTK3giJ7pYdJpHp2H7guzTeG/
         shU0+CeORVu/j6e5K+D17SM4bZzypnLO570PXAkSBv7BIComgx+NtqBYykMDMgnwuCuD
         ZQNQ==
X-Forwarded-Encrypted: i=1; AL+hErF81t7JGFbmpkB5gy+Hf78cLLmNgkVsv/iUifQcSF9rjYVthbxejVz9n3iZFGxlTpSXZwh+Fp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgP6RjgRy9iAHQktXiOhCeCJ/qzytdMpxaKWDCjPdYLwOPde+C
	tJlkks7+zXw2PyENxIENKHRTEdGi28GcGb2mCowya9X0Xa90U/6Lg160
X-Gm-Gg: AZFdTZeRRPNBVvd/MrQ0nVtUHgLNaVOIJ5ZbPw/5r2+6rp+1UPoH/lUJijieFNmAa8l
	6TGl5IWwqdXMHqiVM4GfycmVY3bLtBCx7e0XVV5h8vRp50XUAtfen9+kjD0N8W7rooh8XTXP3QB
	qsvHduLSQQ/yMvld4slUfTPw9VHuC2Hf8ogbDvLrLDlpqcjmbM8nEqEtWld+9BFZbbK+a4yHEBO
	qaaTtXTQhyH4n5lLNbHfjGEwH1xriqkegsQrIq3ZCsynU/vzE/VNCxuL9vMukDTlNaY0fCK0/hi
	IuPhUS5N8Mh8Z8BYTiZQTPHxn+eejDd+LqSNbIDvGDxKRmx+uU2UlMg6TFF54hj7kRiFL0H/W2S
	Bn9051tewOlaPVN6H8r6B5zpQueD77aL4F4nTmL5cWO2AQghMiAqzdBhPEOcvdNJKAvCwkbJYWP
	zfAi7y8KZXjBRpG5XoY83LzpsKiP6jeK9Q23OMopLae79Xs5akkriV/ZkehOhECrzSAFM8hw5hj
	UyBPL+AKGjAymRlL+70dN0yJAt6YN/Q29L8/kFEcBWbVo/Kja6XXNn7XFfspSgGN+i3GXeNRD/G
	Ed7mG975XeVoGOpFoI2DqMTfxX2SeIS2fxFqBsnb8zbqDRTkVLnKGpazOi6U0EbHWht/rsbr4Lx
	S+3L0e6p62BXTYFZyUYqc+QJR+w7OkvrZofgFdWHDVn8HijQ5nEt66I3k9QhumNa/vg+Zb9yJuk
	4P
X-Received: by 2002:a17:90b:3c8d:b0:3b9:9e2b:7257 with SMTP id 98e67ed59e1d1-3b9b3a8bab6mr5978090a91.19.1797863781594;
        Mon, 21 Dec 2026 06:36:21 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b43a6fsm12831987a91.12.2026.12.21.06.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:36:21 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH 0/2] x25/lapb: fix two socket lifetime bugs
Date: Mon, 21 Dec 2026 23:34:02 +0900
Message-ID: <20261221143411.1737-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two bugs in the X.25/LAPB networking stack, both present since
Linux-2.6.12-rc2.  Found with AI assistance, reproduced on
kernel.org ksmbd-for-next HEAD 14be9d75aaad (Makefile v7.4-rc6)
with KASAN enabled.  Reproducer available privately on request.

Patch 1 — slab-use-after-free in sock_def_write_space:

  lapb_kick() places the original skb (with sock_wfree destructor)
  in the LAPB ack_queue while transmitting a copy.  If the socket
  is closed before the LAPB acknowledgment arrives,
  lapb_frames_acked() triggers sock_wfree() on a freed socket.

  KASAN:
    BUG: KASAN: slab-use-after-free in sock_def_write_space+0x85/0x100
    Call Trace:
     sock_wfree <- lapb_frames_acked <- lapb_data_input
     <- lapb_data_received <- lapbeth_rcv

  Fix: orphan skbs in lapb_data_request() before queueing.

Patch 2 — NULL pointer dereference in x25_sendmsg:

  x25_sendmsg() drops the socket lock around sock_alloc_send_skb().
  The backlog may deliver a CLEAR_REQUEST during release_sock(),
  setting x25->neighbour to NULL.  The code then dereferences
  x25->neighbour->extended without re-checking.

  KASAN:
    BUG: KASAN: null-ptr-deref in x25_sendmsg+0x488/0x840
    Read of size 4 at addr 000000000000001c

  Fix: re-validate neighbour and sk_state after lock_sock().

Hyeonwoo So (2):
  lapb: orphan skbs in lapb_data_request to prevent UAF
  x25: re-validate neighbour and state after release_sock in sendmsg

 net/lapb/lapb_iface.c | 7 +++++++
 net/x25/af_x25.c      | 12 ++++++++++++
 2 files changed, 19 insertions(+)

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.53.0
