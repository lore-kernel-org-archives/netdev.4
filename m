Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663495;
	b=dzWxlZzZ5XxYrUQiHiJsTc91ygA55E4A1HeMnioXjk3t5Kh9kZ0FeJhxA/tsKgYZkb8d
	 cUhHgjpOdeGDffiKWvd+dSbimKpjoX3IMntXipysLF4S+jts9GbC37z/88z7+JYHFu/ez
	 KQprpOT31FD6wJr29aODpsuZSMleZqXSc/C/zzMtU+ihuhT2Azkc4XnWOdBpH7RH9kIFE
	 QXavG8pVk8Q6RBTgjW4aNySW7NtfJsU83scRg6PqcBI45hynf0zItjEOnR+mZ0/J8Iw8G
	 JsBn6hc0iNzMFdVS6mIk3KpAIxHF9I1OGHIdu8R55EfV1kmQG3iFoVoQE7KHgLeH45g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
	b=cATo+6zLn8smav1NeDi2F5d4NaTcCQY+U9hz1ySFiIKvpWC1twk6F1709j17DhdfELvN
	 wH4IScGEFDhgfC+KPK+7e+u6VktxKa9FMyU6uYG8bCrR/ZXwXu8JRYrUSmqsnt2pwv+GG
	 yA4IZXw6xp4qFmaR1RJCWjYfu+cSknttUdMMkfa+JLSqJBXpHzlp9AtRRzlKujgelZWzJ
	 ohUZ7XC+EgiL3oD391cQBQDaDUS5BwLdk1Xl8LHB+uqJH1TKyfZDTCT/usOaQKK/Du6fg
	 ahuB+o/Az1dLebq0XDTSrKvMGMPRxpaGeUx7TLhJCt5kjMQ/GMLrDxTsToVbpinz3TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBNxgdqR;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D11606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBNxgdqR
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so272593e0c.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663493; x=1798268293; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
        b=GBNxgdqR2lGYT2yWW7Udjh+irEOp1IctbubrjpQ8LLjNSMDuamEST4S95QA2A9/OMz
         Hb/M4VNwS1hDxNZySuMwJbGXtayLLu4hDkKwHTjfyUojIpEc5oSgvkDGjZaBY3vcFJrQ
         Cf+sh21KziAVho72uBMznIdK/C5bLI/2fcGM36sNiYiTEN3ORXa05eBHB0kR+P+t/0KG
         6QkysQIsFk7HWbVbxB+6p9AwQugParAys3LJRD5Q7UMp/Imn+wlCefVaj40H89ZnbAwF
         7BpVTiE5QgyOAU1jNgjTmRENgT2S8k/lQho4xdw0T8RTiRmMjNUWndaK4KugROrXCrqd
         yFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663493; x=1798268293;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Izlt7U+9ml6wyPflmW4ZIbHzd7G/1tqDa42SAnAWXVc=;
        b=2LoPV5UAqFY4w5JrInOfj/J1VDdP1LJlz8WeQhrcgRsDsfamNDz6ARLCfH/RZucQ4m
         lWoFK//Xqpt7UBAlhlk8y769gMKiUxJDGiPMCwFFxGPBkMnufqJY2vMFqvlIr48+6dxG
         OxzUv6ZirNbqotpPg3aPMKEjBUZC1SA4BisvojATbIFqSCkE103BSjmsJeM3PPbcbtZx
         ejgUDaW9/q8IubSHpTmCLobEaFWaupzreyR3N/y9Pk5LK/qc8d1VA+KgNayAstXFkhLx
         8Zq2hEmQAM+Lmt+3cJKXsJqgduaSo7khlU+19eyGP7OLWbn0lO1ORIHGmlCfRm9bsZJJ
         O9tQ==
X-Forwarded-Encrypted: i=1; AL+hErFYPCYQO4I3D7Hkv+LAD4kqBeDPf/iIYtoNcveaMS0Ua+ourALtaNr4TJiI8XDo/l7YpQY8v1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsMxC+d6sOmnquozleSm/siNZiS3MZqArMuU3ColbM1okQ8or9
	2SV4BGNC55ZO9iKx/vRfAzU/Nn2Upsqj+TlJ3Ajy0ySVkRZBiSqNkDpK
X-Gm-Gg: AZFdTZdd99o576iS9lIlFXQ/z5d52LQ0+mTlqPLdgzqOy09tJpDzqS3S+svjVmX1Bcx
	AKmbk00ZGxw0wKobkHyQDbH75CRs7R1Nly7IOR97QvLd6ar4iu8kTgRNO04z/U8oMuYh8cxiN1L
	MhxYG5SSEgI081ng/HGzJoCYDPHLZ4oeKu6O8FSJ7KooBjn5E9FUHBfVhvk4qkxEStYUELsp5+y
	DQeN8Qy291fo0T39IzcPxFy5dN9zxyzncUdONfQ7rt2oKKneN/GJaY0IAShyosGP7TtIM0hmhza
	k0yX0myZKgFGO48I93xOEXlTSZLDgzwpzHGezzEsvp81gEkTwvjoT9OCL26lM1Z8+xEPJvrzd+P
	NgUAdDUxuMG0TEwkioCoIbfJi1kd5GlcU4ZzAlRiBR2bgZC+1KIubCvMy5ZImHXTanDhP+IA3T7
	mXqsIMP0d24Jv04v4c+dIxBot4taC62Lgu7T0CGh0sVdVLPNBPT8AQHZA30Cc8QOFUtVk+2Yety
	UFnt/wECoUXurlezfUtmUEqVGrMIu3Cnq8ikx/KQcptmP8PnhfvJMN8cyzZBpHd3z9ddX/W/VIU
	+VLaxqOGmhdPV3iSMEJq+CgP6eDagTB3rznI/o+bhowk5KfBthMFc9HT7aZH5bbowh2oOkVTBvU
	27CRGoe8iu3aCRLRF1xJtDRFlrinhADj8bLxy3uKEVx8lY4Gr+HqSBRQ=
X-Received: by 2002:a05:6102:4498:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7dd908e79cbmr276753137.27.1797663493204;
        Fri, 18 Dec 2026 22:58:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm204094241.6.2026.12.18.22.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:58:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:58:08 -0800
Message-Id: <DNOIITRQFBA6.1AV868B6O4IVR@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>, <bpf@vger.kernel.org>
Cc: <varunrmallya@gmail.com>, <kc@kcsrk.info>, <ngs@cse.iitm.ac.in>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <yonghong.song@linux.dev>, <memxor@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2 1/2] bpf: Back the full raw_tp context in
 test_run
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261208070905.128385-2-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c> <20261208070905.128385-2-r41k0u@ubuntu.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 11:09 PM Pragyansh Chaturvedi <r41k0u@ubuntu.com> wrote:
> BPF_PROG_RUN for RAW_TRACEPOINT compares ctx_size_in with the
> max_ctx_offset of the program that it runs. The target of a tail call
> gets the same context:

bpf_trace_run*() has the same problem. Your own report has the splat.
On sched_switch args[] is 32 bytes, and the target can read 96 bytes.
Pls fix both in one patch for bpf-next.

The oops on syscall tracepoints in that report needs a separate patch.

> +	ctx = kzalloc_objs(*ctx, MAX_BPF_FUNC_ARGS, GFP_KERNEL_ACCOUNT);
> +	if (!ctx)
> +		return -ENOMEM;

No need to allocate 96 bytes. Keep them on the stack.

Don't zero args[] in bpf_trace_run*(). It's a fast path, and
raw_tp progs can read uninitialized stack already.

The diff below builds, but I didn't boot it:

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index dbe68a0..6163db1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2192,7 +2192,8 @@ out:
 	void bpf_trace_run##x(struct bpf_raw_tp_link *link,		\
 			      REPEAT(x, SARG, __DL_COM, __SEQ_0_11))	\
 	{								\
-		u64 args[x];						\
+		/* the target of a tail call can use that much */	\
+		u64 args[MAX_BPF_FUNC_ARGS] __uninitialized;		\
 		REPEAT(x, COPY, __DL_SEM, __SEQ_0_11);			\
 		__bpf_trace_run(link, args);				\
 	}								\
diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index d6c9dc6..1631089 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -787,6 +787,8 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	__u32 ctx_size_in = kattr->test.ctx_size_in;
 	struct bpf_raw_tp_test_run_info info;
 	int cpu = kattr->test.cpu, err = 0;
+	/* the target of a tail call can use that much */
+	u64 ctx[MAX_BPF_FUNC_ARGS] = {};
 	int current_cpu;
 
 	/* doesn't support data_in/out, ctx_out, duration, or repeat */
@@ -809,14 +811,10 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	if (prog->sleepable && (kattr->test.flags & BPF_F_TEST_RUN_ON_CPU))
 		return -EINVAL;
 
-	if (ctx_size_in) {
-		info.ctx = memdup_user(ctx_in, ctx_size_in);
-		if (IS_ERR(info.ctx))
-			return PTR_ERR(info.ctx);
-	} else {
-		info.ctx = NULL;
-	}
+	if (copy_from_user(ctx, ctx_in, ctx_size_in))
+		return -EFAULT;
 
+	info.ctx = ctx;
 	info.retval = 0;
 	info.prog = prog;
 
@@ -847,7 +845,6 @@ int bpf_prog_test_run_raw_tp(struct bpf_prog *prog,
 	    copy_to_user(&uattr->test.retval, &info.retval, sizeof(u32)))
 		err = -EFAULT;
 
-	kfree(info.ctx);
 	return err;
 }
 

pw-bot: cr
