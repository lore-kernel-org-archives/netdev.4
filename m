Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992505;
	b=qgvGv202FoN1wJrN1YsjAxANvUpQFzEkJ8YOm04WiKsE/psR+0Y6x4u+BSu2SKyWYyXw
	 GPItajrGpugB8nR97ADWtBZrFatlcl+jP/vTa9Iy2NzTSbdp1O9IYH0RdVeYbsKphlGJg
	 lJ3gkSqgYxqFe9MGiRg343gld45xYjJGoVMAIXediSN8WZS+r8nnFQ//MQUVFmQ8JeFQu
	 t/9Slp8nrbmaYi08exVF0ymcloi/TzykcHnnrwviM17FE+pn3KXZfl+nxuRH0FsoB8U5u
	 bP7sN5BjXpyuSagS+E1R4uEPcgDCjOI3RRPgEHL9pV+5pHas4lvA/XdW+p7oCc76axg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TdWJIMJU7aYuAN4j1v8q9OvtXD3P+bolRCZyQsJFR3c=;
	b=NH9bTn5Xad2QWRONVSSGPTBAggh6lRZ2/uv+/DIYXin/yNSSR3YRdZebVSbqaRO0hjGY
	 9ZLBjwm+uKrZdD9o1T9ug+xX4MmAv3KS5Le/41DIhVwLNuL5G0a/HJKxg1lSb66Kxed6E
	 Q1xEzwl9VjxkHnsXHuc0jmyE/DBae7OujY6QMyxVAIPzS6jBvfA/0px6bryHi7dEZbPmP
	 IW8ZO1PnL6gVUYLlJyCKccQ3IU93OCOGHL8PyYHDiAyTU1UVbjEUlOEK83g+jD4DJC5i0
	 9S+rdNFKjZ80MCxfh2LxlrNy8knRw8MvjOq2pm2evubGrJWCsLenSVOOfSfbawanF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K6Zf6+Om;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B8D606A6A4
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B8D606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K6Zf6+Om
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso3431435e9.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992504; x=1797597304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdWJIMJU7aYuAN4j1v8q9OvtXD3P+bolRCZyQsJFR3c=;
        b=K6Zf6+OmYp+ployeQ3tKPqN5ElKdSmqCRuhyf03CDk5ft5Ua9R7WVGAlsz4sedus5p
         RtqZtrHjLQfzc1G9JTjL9KDv22doNzCIbKsPbdO4w9Un1GwpCwa/6judXp+w0MxO2aSk
         SslObfPjQd3nQgraO3HIDxwGyeeTpd3qnZIj0znsGLQFdBpCpw4JRQvAZOAxuInYLySz
         yUJ45hZUVS1ytpXsxX5hSk66jO6KyErnK2d6USwzz6pyh1Hf+GCvxUFX+n+iwE49IzYw
         q0ZKdPpNkH1rhSqYO0LWeMFWW4lSGYFlTfz4ySE6YwusRTdALn7Sz0c9xIpyBtWErvFK
         wpdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992504; x=1797597304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdWJIMJU7aYuAN4j1v8q9OvtXD3P+bolRCZyQsJFR3c=;
        b=mCFZqK2qoTNc3HOUu/XEpO94GVVUsf7FwVaszvPFJS7opcAQn3IegjpWSGcWrdnhki
         hkmhJLIlfFO4olaDH0xdbdGfIHvMyWJOJ1mR1MFgw6onyqqSLt36ZmHOlBhxpG8Y6X9V
         /VbTT7YWUtv6IxNO7snS28Gz7ishRoEwmxFcDVC3N25ExgQ68raW58UlvsFGCOsW2W/8
         YAuOG+kwTpqf8TNRjYeU4YvrQrByISBZW7p004c9nlfaQuH2tnGxUaBTs8/024EqN51A
         nmf1udj0pAB9ZY9Az/9JEFce0YWe1KN0gYIxmgPsHGG0tUf+wssPARCSLjiZ2cK6vhbY
         MyTg==
X-Forwarded-Encrypted: i=1; AL+hErFXoAwjzg0Fa6iRe7GMkghhVgJTU0i9x43JNNQ42eHZ/+GJ9nbr6J2V/DeiFtZGuQuUpsK3UFI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FUk0agefdl63knm/O0Le3W+mB72DA/O7lodQvNiSktYDkUQOB
	k0glcopMlWb2zuNMbB1J2BPGW5LGbZYw9kVho3kTW/d/ij/Tciz3QGueTMYw4rvscZI=
X-Gm-Gg: AZFdTZdoeNlrzw/SCA//FDOpsa5Lgj/gt7Yn9cqx02eSImnnY0VP58kweDWbaftet/5
	dQ+8Fr50EPZATlmiYlAFtDxqh2U7yqjjpJFWRGw4R5E4rWt51VQ0JO7DWiVRAKGcN/UURKs9Hbn
	y0At8aWP2KW0UnfZA3QNP6kIW+9wsjGvQkONc7WzBlXVdkmdDvAshH6dKl5nWjwhC9iL6twD3S5
	JYQPp8ZnSBqIN4TgW5fz2K1OJvoKFgzE0W3kjpkQk+9BLt0Ryx9+bbmTuN4TjonPM8fAsEtwShP
	cMOrOfKklUYShiyn3kM1lgAVOriKRSXvCyV5/SaXFSQ84zzufNFBrLCCURbvRTTjaaUCT1iOKC7
	1d1Wqa22RBZmXdj68fyLB8XxMF3ioynmgwL82kyrhG4O2D6809HdvYmcWSU9Am7BjsU72k3eDxM
	4sTStwpTjb9akXFSPVFeLb9LDamIu06OJSeGIDt+byZTxktzFEm1Igw3LpmakUEqqsMcxFBb/6f
	kAxij/qQexRXhB2sD3/VPD2bD8intlcBFsVGOtRWiVCRnpT8PMSnc46OYcm07cdnw0BoOQUR8QA
	RqNLhE1O4hIES3huqcsyK2cS05bk8KRTUvGD5QDDARjk00lGEZA=
X-Received: by 2002:a05:600c:19d2:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc27a0831cmr48493185e9.14.1796992503672;
        Fri, 11 Dec 2026 04:35:03 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a70df31sm66654555e9.2.2026.12.11.04.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:03 -0800 (PST)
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
Subject: [PATCH bpf-next 04/15] bpf: let JITs report support for direct program calls
Date: Fri, 11 Dec 2026 14:30:33 +0200
Message-ID: <20261211123044.4037985-5-razor@blackwall.org>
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

Add bpf_jit_supports_prog_calls() so generic code can check whether the
JIT can emit a BPF_CALL to another JITed program's entry point with the
regular calling convention. Enable it on x86-64.

The default is false. An architecture opts in after checking that its
JIT lowers such a call to a direct call of the program entry with the
native calling convention; otherwise callers keep running the members
themselves.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 arch/x86/net/bpf_jit_comp.c | 5 +++++
 include/linux/filter.h      | 1 +
 kernel/bpf/core.c           | 5 +++++
 3 files changed, 11 insertions(+)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 85bae9e98c2c..05b953e5e6c9 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -5948,3 +5948,8 @@ bool bpf_jit_supports_fsession(void)
 {
 	return true;
 }
+
+bool bpf_jit_supports_prog_calls(void)
+{
+	return true;
+}
diff --git a/include/linux/filter.h b/include/linux/filter.h
index c70b9f540080..f17bc3fb8f09 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1543,6 +1543,7 @@ bool bpf_jit_supports_large_stack(void);
 bool bpf_jit_supports_timed_may_goto(void);
 bool bpf_jit_supports_may_goto_insn(void);
 bool bpf_jit_supports_fsession(void);
+bool bpf_jit_supports_prog_calls(void);
 
 /*
  * Whether a recursion in @prog can be limited at run time:
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc200028..65a250179e0e 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -4059,6 +4059,11 @@ bool __weak bpf_jit_supports_fsession(void)
 	return false;
 }
 
+bool __weak bpf_jit_supports_prog_calls(void)
+{
+	return false;
+}
+
 u64 __weak bpf_arch_uaddress_limit(void)
 {
 #if defined(CONFIG_64BIT) && defined(CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE)
-- 
2.47.3

