Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992504;
	b=iqZcM3BmlmLNIwhOWixWpzCo5Si6pLtN04ouknbW42IskC3lZjDfJiG4UU011dxAJxGP
	 lC65VZq5J/6706/l/U0wbHNDu4taDaymjUTI4WblZBWKbWObNMNAPK6WhX5+86PR+7Lji
	 MqgBDSJG5rN96O4sXNLVVFTQou1NzIT6q1k0tjB1XA9k0rWVXQHC4yfhzedlBPakiJvKZ
	 M/F8vRU1IDyPkVK1zMj3cI1Cc1ME8LCTDPBUEJ6ovJ7adBpFvhqhHybRKVNEewbAQnXrp
	 QKXXfuxtsn/Jpv5B9QO/RXQEEk/Pnf/ugmQSWWrR0u3wuD7P6n3T8aoWdtmVtrOZZ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dtt8A62stN1EFNtHwjS4Iw56MldG2yjDwWmtGd04wRc=;
	b=WpG2EJNAf4PHKW0aO5XzIQB5GPSUZsk6YQEF1IgJkzTlVsVbh8WFP/1InXUgT+NLayfg
	 MfKlQus21i7ZNq2+WWeXmLwG8LQnqNhUKG4ZUWBmegkTX9Zer/UwiCu6JhMsOKsIbVMnU
	 fPHOyXbGvI+HHFYk1YZAO4ngJU5d7cJmy3i8McbXCNdzUTRmIUoTBgShKbEpHKFEifLdm
	 VH+zqMPDon6IBP8K6dqVlbWmOdtvQ5CIItsPZCeKCEXcnz2ZdFPFj34/SSlhF9SdZaU9Z
	 UQWkMNzQuOSONKAp0+tzod4JBQcRZldXHwnUElXu5PHNa8+JdbZC8MT/VWlqxfI1PWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=e1v5TjaY;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0298F606A699
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0298F606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=e1v5TjaY
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso3431215e9.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992502; x=1797597302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dtt8A62stN1EFNtHwjS4Iw56MldG2yjDwWmtGd04wRc=;
        b=e1v5TjaYZC/PWICdNhk2bIbsD+awAUF70CmFDIRr42BR9RCNG2RV8oPcQH1fBeBfoM
         2vdzxePKs0mtSTtegSntTJ4KVrePZJliRHqAfQEO/UP7f7YRJKXNSQ1my7BFcGUrXA5I
         n031utMTr5FBrxMXyn0CQweTnowjxoAC4k1Z1VE46BdRxfFtULDlRoPAFpGrwwQKmRKE
         93CYDRboebFwl+Bv8fcDKEYkgz7/efPBW+LDRdS7qhK0KeawB41DH/jA9XQDJnFWfkfu
         inajPWvbQIbZBGrzcBhfhdqhY+8jh5xw10cPfAW6Zihmvckd0phNSU/gYmBxeo1uBf/0
         PERw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992502; x=1797597302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dtt8A62stN1EFNtHwjS4Iw56MldG2yjDwWmtGd04wRc=;
        b=nAZD2SduT5FsnaXAGMrdkzL0yrdcki5W0tHpssev25BHSE8N8obhJXGEUh1odO8gY/
         NwFR6RiTEI/OkwgDXherrpiZTOtWfWul84vqc8lIMPkilpq/PWQ2mDx654ZqybBMq/6l
         mRBTNARu4MGpWBhFeu3XpXFzhm5ueS+gejKri2K4W2zq9w/tUclKRNS71ZGenzT29qqo
         bYcCU55rfd6p38Si8wfkEXrU9XawOV+6Ec6iYqwKL6RgDHY4vrTO95tHr71xKaw8XkF3
         z5XnhuJIhZ8hMaP3eefhjlw/GmLAtbpsMRhpfdRJC1knP0XqbgMQkTnWLAFWYU/iWNhJ
         Y89g==
X-Forwarded-Encrypted: i=1; AL+hErHp8mkdbEqgyOAPqB1Nng9DtyFQ/bBI7boXiMDCEH/aUAXECGmrjVvWyu8E3j1k0vA2TfSmGZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wGNJyOmzhJA688ed6misdgpIhH2Yerx7bPZjdOV5k1svExRFX
	mKNAJdnrQXuGj2Xw4oIRlG5H761D9vxb7+VRqYuPh/OeZOOD/+u4VQHfbfhMhf6bezQ=
X-Gm-Gg: AZFdTZfazYPC5QhvcinLi1chW2Y9VCUm04EAzOPfrknQw8nxhx1RiQxXYABh0Ke49Na
	ELSmoEyS3rpV7RbjRpvH4RalTblFZGlgrM/mxQykQC2gxrrZHcsKEf3u1Yavx4jo2YCIfROYvdx
	yrtiOTP9CRgOiYPXEOWD0wj/CcJZslSICtRUWVgyLu+JSBg1zx3TnbZqmE8y4I0quqwbPA7JkCj
	6/gtgIsqMVjUYGfmpoaiI7yveSS4oSbpMysmfWZou6WoqIsKSK8z33TVVDGh9ELl/2fgcuMmINM
	igcSNxP9CsF4OrHR1VXe+jvebaF8qX91o/dhDHlNkU/8jewmL7lt4z+PXbTaunYV/MFtmC3cl0b
	BISbegwCRTRQfS6liAlIi0WFOl2B2pjBCmUdCxG9lnDs3GRqZZQntQPTO2N/Txz5G4TIqLcoX0V
	rq5ywnULPe4xUHwh7nDZAQbEe9NmeKiKKUgsr4NwidTJth6g+BUYt5TnaBOUw2vx+vBjXfZRgLl
	ZzELsEFK2Suj7Fa9oTlndnDU8PBxuhomyWp9VvMKN0KBSiw2n/qGYBIhOrd8wLvOarX4OP898qA
	b+gVoQuAkPERCgi257IeLLcTIffVlM88Iw0MyjN3L1tgUwoGlLY=
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2439:4d7 with SMTP id 5b1f17b1804b1-4bc27a31ecamr51264265e9.29.1796992502482;
        Fri, 11 Dec 2026 04:35:02 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e341e7af27sm4731074f8f.26.2026.12.11.04.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:01 -0800 (PST)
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
Subject: [PATCH bpf-next 03/15] bpf: skip unload events for programs that were never published
Date: Fri, 11 Dec 2026 14:30:32 +0200
Message-ID: <20261211123044.4037985-4-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

