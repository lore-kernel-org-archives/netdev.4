Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798921529;
	b=UVB/CO4Gz90LSv5CqNF5nIuuHuDy9XDVk5KTQta9Z6vbheNFPqYNOmkL2iHaeBNq3sSG
	 EC9640bh2mlr/xZlPCA4m8rkKfch6wJMAvu75LbUVnd8YM3xO1LoOIGA+roe+m588/dTw
	 wnH+k3xMbrFfJCmTzRln8daA3+shMVJoG2uLz4/hPQWJ6Hi6dvFgbriiND5IoVkjQE3FM
	 RzI/pCRMJBe+cg1J9veezAHVez6Xc5tGG6pmZ+JsH9z7jEx1iJJEO7wu2VsK8fd9AgrIc
	 YsdyYdWJ+Fvtck/FQ+JVidR/LiljliPUHWy4rKPBnLglv58JxeAuGgjyDDCUjZ+IeVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798921529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFxn+OvdyjuWJAPPhdX/RtPrnFwnRND6zQcqMezwISM=;
	b=ssxbgAAjEGOY8q7yArLDWfkIIuq++Bu0hXINEdytNhHtebDcC9zCxOhnIuasZrfZmka1
	 9aeSpZCZz5D6qu07sko4jWErucMZABLoX/2aujwg483LBRUfMq80d8pXhDNWtRTbVpdAR
	 omvDDn3xWpFAZiw+wrQTkQaqBOS83LWx7KIDbKXGVDDcX8tlUrhJ2PCyyVR2/lgHcLlNB
	 fvxTIaWUsfZNK/mpKEX4AZ6bMqZC897m4ESSP/FmhQ+KMqJpMaT/H3z5V9k9t1b5fVnWH
	 wBkP918WaL7kS3DywyjIec7Op3hgAFSO+k6ml0cH/hPHX1aBllpLmoiisV4C6JrEMHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NRJ9223E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42FE606A685
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 20:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42FE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NRJ9223E
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-513bdb69fa2so6430552fac.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 12:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798921528; cv=none;
        d=google.com; s=arc-20260327;
        b=MJ7DlJhISNBPrqGlJ3uBOBC9EZvbefxtdFgX01SLuO6el/sjYArdOcxztstw6kNSRY
         +TUbTxsVidHFaSzAI5KaAdF/1c9eZr8dkA8s0rEdGbdpdYomyIOsZijXbe07iJ3FvOn4
         gdSKFH1k9qumVrUvlVqFA/J/njY3b74I4TEhPOXFHq/j9aVveeHqGD3nvbTp/oeizyqh
         7ZSSTDl8LJZYgoY/XQVwcZ2IHd9scCiw5KP+7zKfUPZpSwzDFNJvB30bLoWZ1vgtSoUV
         +FFE+W/XpSP80t8L/FqgQuSvHpXWMmke322c/pUwxyZXfrczjr07n1MYDzBlKUOYhJWu
         CJHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFxn+OvdyjuWJAPPhdX/RtPrnFwnRND6zQcqMezwISM=;
        fh=1McbQsnehB2Rc/UGnssfGfjFmZPKQbNZjTM0+XBMoIg=;
        b=N3i8UabJXclU70Xgja/0VYwfGd07q4PazCc+d1R2LzlRUWM4N14yX7zp/R8/yfdVQj
         LolPBwasRo0GaX6H+7pEC3fXYqUhXzrPRo9jtF2Ltwwg8VnnmTO1zI1Vwo3S+wHwPEub
         jTAM9fJKD9Vo5rqapyMhW7O/aJxUI5MNigKhhM3TTEJlSa6B9khUBFpyIN4nFPkTd7vf
         9KyNtXPid83FTOYoxvG9OmkJq8HiRsTbR09PTX2AS74ce/3di9DGAEjoO4ZQtK5SPjBY
         CldGWxdvRCkRV2+/uEfeGtoTg0Y5Agx9vzLEBgxmeaMmtvZXa08nBRKlFCWtdYEym3f6
         p6rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798921528; x=1799526328; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFxn+OvdyjuWJAPPhdX/RtPrnFwnRND6zQcqMezwISM=;
        b=NRJ9223EkmuGlTTLsMHVjWFBlcOz2p+q+JBybkErHz83UW13iz/Rzu+tmglU4/s5/Y
         n7bjnDzoydhUQvHoiamO+fVD8SvN0pm0YinHkz9nr7JdOtoCTf0axzPwRhj1WbQpH8+y
         OLD2Aj/GO+jXJqASZI9xVJ3uo5MFgP7iXb8X25zbnGVxvh/979/dBcqLddCq/ryfBbaX
         Q62iWFGk4BWkdsskvP5evWAB7jUsbhc/LTq5oXXggbN9PyTkZG3GRUtOIWCaCO2tISZO
         5RDkYbHrEpsMSbkGw5UafP7XhnbVIIbtJAD+SWok6KicNM1J8zWRMucUZGWU+SJt3NWw
         +D3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798921528; x=1799526328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFxn+OvdyjuWJAPPhdX/RtPrnFwnRND6zQcqMezwISM=;
        b=rSUNVz6PJD6p7uE+pmPrD9QKBChZH8T9/pVdi40/hst4hatkEzFXcJfARX1Beio5gy
         BTI1cdJIVIlS2ieN3NY49oRikdjQgSqoA42FJQ0Wd0nauhjirAMrdtrp8VbflQ261sg6
         QJFmS5eVC6vctvDFNOvXr5jVzh5Zk20IEAgL04zpkok/Cmi8HGzfgzQ0eQPqGxqW+Pxx
         iu/YxbObnLYabrUo5838ULCnESBcE1w5/ggsmzinPDLIn88QU+SpQkm2e99zGGwAYGbi
         TXVvmNtaDRmg7xsniu1cT2s62XqfaIZT4Wu6c0DlvJkmnsm0jI98dRjnZsYUd2C52G7y
         YcBw==
X-Forwarded-Encrypted: i=1; AL+hErFbMR3mg3OF8byh1ovAcf097GJsvLR8jW8+uLw8BN28hqKu/7PjM8ntCKlCvvlQdNigYxpsv1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf2TFKGI9gHDLkN3Uyl8Xt08ZgWvu5rHq3iZ9Ae4iQCZgUr/wx
	e2oydMMInSamYdftBlTq8hJgMFnzvitccMKccdRRwoU5Ng4/EwSyWEU+/MGu8Tr4WsiV56XqYn2
	vm+/JunDIuKeQ34X2e0rAFXRhVMnbuJ/QLln3TJVR
X-Gm-Gg: AZFdTZdxCRz0q9FJmDDdFI2AQwZ/eAVaCpeiYNkNCX/MM8rEvLLyhPFNbZZbA3LZ56k
	177hVISs14TzWHNJRjJ07HkV8FTeQaPNRrJT0cgAtqYaOWmRdZ5l318SE9AkiOvnHNPQ8BA0jRJ
	5XMaprd+q4WpNMSLW9esv9WJPVVUkoL8vmnZaJoSuPbQ926P/gPpUrQk2ezbOGVxLofD0ROBGKD
	e4e/ZoGZ87nL2ItrR7mPYSvAL76Ciwd4btSDOe8vGXIMGPNXc4J3VqoxBEUts/TwEEanRVJbAZe
	tutiGBtYpFg9MIPN5kTQ3EPXVRv54x3qdjehzPgQQY3d/fhFtLHYjkpN+Gwzgm2xs3HDQ5de0iH
	mzv1CDFRRGlY381Nw5Rjm6YKxfuEe85b6eJhpcRlsEwWAe5V2y5Z6d/O0NZd4xIa2zS8WggM3du
	gcZKFhEo+2byh68NhZG+s26FScMu8=
X-Received: by 2002:a05:6870:c266:b0:517:a246:f26e with SMTP id
 586e51a60fabf-51a789d7c42mr30654947fac.53.1798921527059; Sat, 02 Jan 2027
 12:25:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com> <20261217142100.GZ32164@unreal>
 <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com> <20261220112102.GE21659@unreal>
In-Reply-To: <20261220112102.GE21659@unreal>
From: Jacob Moroni <jmoroni@google.com>
Date: Sat, 2 Jan 2027 15:25:14 -0500
X-Gm-Features: Aa3M54q7-6Lk-B1KrnMMZ-BVSh3ratK0FqIQHPArnXjH39a1D7a7Qe4knPQrjZw
Message-ID: <CAHYDg1SZRf0dtN2BL7Y39wv2-RBLfASBDY=_TS4fu7u4JwigDQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
To: Leon Romanovsky <leon@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	jgg@ziepe.ca, tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, 
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com, 
	brianvv@google.com
Content-Type: text/plain; charset="UTF-8"

> I can do the same for you, as long as you clearly ask me to do so :)

Sorry for the slow reply. Yes please, I would like to use that approach
for this series. Thanks for explaining.

Patch 1 (idpf and the IIDC header) is the shared patch, and patches 2-3
(irdma) are RDMA only. I'll update the cover letter to indicate this when
I send v4.

One dependency: patch 1 relies on "idpf: wait for the reset completed
state in idpf_check_reset_complete()", which is in Tony's iwl-net queue
but not in mainline yet. So I will wait until that is in an -rc and then
send v4 targeted at linux-rdma, with the Intel and netdev lists on Cc. I
will note in the cover letter that patch 1 is the shared one.

Tony, Przemek: does that work for you for the idpf patch?

Thanks,
Jake
