Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196430;
	b=fM+/T28d99/nBkpveCQqZMkyM0l06YxROEHF02B+FcXeX9s/2N+bSINr9nr6kBNOoFX7
	 +QAHalVZGuRdB5Kks1LVyDUApWJn4o91oaTGVLb3DXeNU4Mw+PwD126l0F4tMu4l4EgPU
	 b1+9t4sKTK/kTmNcN9pWeOZj67lzHT1G4V0yU7LrmLvI5MekCGfPiGUU80DGQMoUbvvaC
	 z3+pIIz4FNStD72Ex3Oluxhb6ReoF+4GMk7gM+wtoEEFFfRYZMcNqmrerOhAOpYWXy0Rd
	 Bl4lwhBLnZBkgQGj/PUIv4KuZkpkn+y53MUuF8uVLNeqpEccUWZXUWpEdZsYqpVM6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKWP+yd51MwOSSj/AtFwR/fgVU+9gsLAALTWzrqU+oM=;
	b=ohx4sMdIcQ4tn0asIxB4pgFCeRBUsjgmKfgvTZMr/bPUUDh6zTxvcb03bevXfbirpNbZ
	 tcLN3uf7RQTKhX6FMRaOlKDCgJSfxjG0b/u97NRGZnsAdhPh9HiV4vLvqqpArq61z6fxU
	 En4fmTaFhQf5Ay0T4UA7b6g22OdrWY/frEo4tb4D4nUWmBnadmfJGalnHB0w03E8c9Zlc
	 n1UPTDUO8bCf+aWDk9NqzXuTqWr9cdCmDkyeOlHj02sowtkwHdEhFI7MDpQjCq8E+LmrZ
	 L4ub7XFQztrLK1zt4gmJYExYMYlM680FzIk6jhGAVYczcBck0m54N0yF0sL4AVCO62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OvEITb2r;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FD2606A338
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FD2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=OvEITb2r
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15600335e9.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196428; x=1797801228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKWP+yd51MwOSSj/AtFwR/fgVU+9gsLAALTWzrqU+oM=;
        b=OvEITb2rJj2LM8X0+u1Irdxt2Oy8jJ7GhDQYhUwKmgarbrZCAnZRQRGK+xSOZ04Y5j
         Q3dL8fTPSORmQHgsNrp/FUs6g9S2Dej1q7nKFHsV4Yc+LnICu/ciPcaLWPZRA7JpYDaS
         8RUOV7yQqrHKg03u+EujEArZbYO4Hm6DYy5DULdnsoxNgIxX1oLoJW/sb6t++89SbnKU
         KO7q/L92aree2yZH2umgVzNro5cGGDG3e74q9w1Y4sastKfTvE6BYCz/poQYhGs1DYwa
         DBa00oehsRF1Ly4qlE0USsTRYuHpA/PkyAap8QpQmdGRiZo/HK8CNB9mmUC86DbPsptJ
         G3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196428; x=1797801228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKWP+yd51MwOSSj/AtFwR/fgVU+9gsLAALTWzrqU+oM=;
        b=JgarP65c+d6L+3698OjYUwSA8c7dapbuOC1iS/UaawoF3LE6lYatbQe9EMVCN+9wn2
         FNUWsqv+Psaj6u0ew+nx/u9wnq8/0UU0aF2ZozXVKk7vJNKFouNkR7Bt5fIO+lynYZh1
         lnfp1zSXB6sj4iGzR9J4hYVs7HvPa5AxNFwp+Zbnx6bsODyql+4ZbQjo0pV5NhrprTs1
         QRxQBkeu05WOXWWDlvrbslSSGBGff2DQBXxTTB8b+0KXHXasArPNUj6DJqV+58CCzG4v
         Ky7miVwQvo2jLAvOO4QhWlEGoL7g7JUscKsee4uMDlM5ShMK7A9rkipSSa0moVzO0u4/
         mCpQ==
X-Forwarded-Encrypted: i=1; AL+hErEIptzoIVgta7MnXTCYX2uj1AeImLtKIn1Uv7eBev2zU/ZCgG/Dzwc6b4LYokqCo9YRo6hHFf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oj5egqmgYLH6FUqFTaB5S+t0wvGs8G5amEnIIHEwGwNWMTwcW
	nuyc7kHgxMKcXcyfPw8bbRYotcfJ4o46OIEdGU5wVE5tR1KESO782EFY905CkW+4g4k=
X-Gm-Gg: AZFdTZc41iBXISP5hE5zyYrtVjaEpuDXB7COR3wfLRDs3GnaKKurEjuQYYcr7YMnB2f
	ThJ6tWpU7hSw+Szm6nG9pA4GPoQI4v5mQFcO+lQ7cWGq/Df6Dm+WsU9ZTL/VNkBIYi1tzO6jazi
	lkhX6U9aXAekvbX15XDGab9GVeyA58Gg7rCXcRa3l2XHejIE9N6/Rb4fwIaRm+iTyQAKje/3PNk
	/Zv9BEMuTCj/I/Jjq5GlMyz5IacaOKF4oMJ/3ZyAzjOKtO4YznDis9CQ4bq/Z4sIKZtlDbosvTJ
	BF8voVYuJSZ9h6Gp/OgJtXRcnnPrMTWjAy+kOurAzWTMjA0lUKzIqKt6nGkqHfLehaay+qQpGj7
	yL0afOQNbwLxPdgWIbX1TB6PJTq3avgCKoPgVL7B4xH9W2Q6CQbd6OKUKICHwbJCV6sM5CdxVGc
	VxBBVDyXb0PP9bcI3aGDG7RobtmrjqZqTAuuZcsxT+fQeVKRxYivv1rjwt9v5tzPrOb/wiVh4Wj
	3BtU6ZR+vc2q8vl+Ijeu3UgDWGjqCCmT88nKhULs15azwFK+k4uplM2MiJIqlZ3a++gtkSTs7PV
	NG0T5I2C+6afS8uAjblfIbKbON9z/F62Zioua/ypc6C1rDlBI+u7e4YeDCnP+t3PqxDce9xq3A=
	=
X-Received: by 2002:a05:600c:1391:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8327c610mr12900135e9.9.1797196427316;
        Sun, 13 Dec 2026 13:13:47 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a496beesm218571195e9.9.2026.12.13.13.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:46 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v2 03/12] bpf: skip unload events for programs that were never published
Date: Sun, 13 Dec 2026 23:13:25 +0200
Message-ID: <20261213211334.3483437-4-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

Programs created inside the kernel without going through BPF_PROG_LOAD
never get an ID and never emit a PERF_BPF_EVENT_PROG_LOAD record or a
load audit message. Releasing one through bpf_prog_put() still emits an
unload record with ID zero.

This is needed for XDP multi links, which install an internal wrapper
program in drivers that hold and release it with bpf_prog_put(), so
every chain teardown would log a bogus "prog-id=0 op=UNLOAD" audit
record and unregister a perf ksymbol for the wrapper's runner.

Only emit the unload notifications for programs that have an ID. This
lets a kernel-created program be refcounted by drivers like any other
program without producing unmatched unload events.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - No Fixes: tag for commit 69fd337a975c ("bpf: per-cgroup lsm
   flavor"). The ID-less cgroup LSM shim gets the same benefit, but
   this is deliberately not tagged as a fix.
---
 kernel/bpf/syscall.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 596d85c3dd4b..0ffed7345e68 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -2521,8 +2521,10 @@ static void bpf_prog_put_deferred(struct work_struct *work)
 
 	aux = container_of(work, struct bpf_prog_aux, work);
 	prog = aux->prog;
-	perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
-	bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	if (prog->aux->id) {
+		perf_event_bpf_event(prog, PERF_BPF_EVENT_PROG_UNLOAD, 0);
+		bpf_audit_prog(prog, BPF_AUDIT_UNLOAD);
+	}
 	bpf_prog_free_id(prog);
 	__bpf_prog_put_noref(prog, true);
 }
-- 
2.47.3

