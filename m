Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409587;
	b=AV542J+PvcFxDYcVxHriEV1hSI8HEX7MOfwsz5+GTBqMc3Q4PBOGvNYZqQ4zoZJ3CYyh
	 t/D4peq22/CpCSY222mz4Xa1PzcihGBsMaEtG2Mb4RxLcPb7avSSWY78eOg/H9uCNVmTg
	 kHRBI1GF1rmamQE8ko2A+EQMsDEHddRplcxvH94GtSIYCpfkdoBqNzEuxKvVOFDYY9EEp
	 nwYaLYuVD+wIcUgpmaje9p8XZRbX0y2PPfO4/nAX7aXsivBD/VOltnqy/yNJQARjzMS50
	 uqieWVQnz0NyL4qo8sDkaJO4w97BlUOzKToChr1iM7Hcgnpmx1x1R/CdZScDs9ty6TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=wGfKv4QkZ5l469rfZc28weNhgd8OF7um6frizu+t3Ts=;
	b=5HDi3vspj6MCJhsYDL3/l5JsaA9lVlmNxhZ1T17Vie36e7WLwX6F2g6IVcmzlnIdLoxh
	 EACIYj24PncbiY3w9MH9yj2SYXUSr3BLtpKrTXBqljwe6DZeuQrEWhhyT5l3CZ77wdqRA
	 +83NvpUaw+MQnf1HrNRzqldDjuwnDMem8GMtk1KcJcJbz9meN/llwgKgwTqq8x4bLZMQF
	 ktkSCC1JgFbACk7fBK5ved6WfMfSRt3j+8mXAvEmbwQzF8XmvhhEIX08OVeya0S+odgb8
	 9eGCfc7/BMI8WzNjnIM7f0Q9CpuSqUIp4ce0PGi/amt68NuMPBDV0g5C5Vidsq4l66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAGYE9zi;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5F3606A330
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAGYE9zi
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso691317a91.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409586; x=1797014386; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wGfKv4QkZ5l469rfZc28weNhgd8OF7um6frizu+t3Ts=;
        b=oAGYE9ziVWfXTEwv1BNEq8QfQpcUaydfj2WZfdBDNTEMbxMYnnsB3R+JpImvRGWFed
         RrVJA/+zcoAVIfjFqJvrLjRKg1Y42zojV6ecqoUI0kqOdPriSgYiDZke0BmWJ4fzwnVg
         /yGOJufbMNOJbBk5yV7OBsjCwurfddcZlkF9MZ5v8Lw709S5/qTUdD3VKGjk7I3L2djY
         +zZZK76k1RJt9azcPsY+uYxBnqwDpXETlhzeRN2pEBrUoTxXXHb4Qljms9BSD18LG6fC
         A4YWL+SEjlgKdgsXs5yJHHRsyDFG8R53CZPcogmVwei/MqOB9K+c6BqnSQvL5D8tcR8c
         dxqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409586; x=1797014386;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wGfKv4QkZ5l469rfZc28weNhgd8OF7um6frizu+t3Ts=;
        b=ZskQ7MxTWdjxFquj31O6adXlRxkgWTwatS9H7j+pUB9R+BYb05pYzOoMBGFMQghKkR
         oF0UyLTycu1SJmzGFPl+YbJgyRNfqkSADIT4nsKf+gVSsRny/mc+WRcL39Ah2ggngxdW
         7aEn5P10rkkuIUVQb6V29LHbDGNBjQteZmacsm905BM+leHSJ0qyq1+cb+TikY6Cr+3B
         7vZ2QEvBsXu4+hjrHZATV18RdpNDBNyF7ByPN4Xsi/UT21Thq35t6SZPXwZSSyBfz0np
         0nmvTN7cE75T9QbL3e+F69IG7KaNmGJUKNGJOS8f3INU3FtTXmPuMt1PAJpZWYhpeIPD
         47ew==
X-Forwarded-Encrypted: i=1; AL+hErHkpHaWjlrg5sTpasfPzcxqg8u/LCblkW+S+1SSSw5rXpXSD0TFbs2/8mOWJgMa6OVk/pRST48=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGusWdQDa5ILbHwdrYDDl+PmfPU7sW/4jV93kDtKgmZ6V90OLe
	iPjhBqeG+lEK4ZjE7a3+UeLnyAkeU6PzPRItWfYQgzr+JXLhSlDiaaBx
X-Gm-Gg: AZFdTZdWjSXL/MIU/2GADIirlHK8BeDvxmEsg5iMMIE7V6/z6QhadWR19Bj0f2eMWzM
	f+r6t8MRYuphqUqDr4YIJ4Z9v83cAyb7/M3r+CbEOTX/+rCo90QWuo7pPacMMopHdkgMFkuyYX+
	2T8Yack6XJkhp9o716Q2oaxiMpU3VrxuhhaxFDe33pVmNe7/0rDjSKyRrxqGKCxLaIAYREhuSbO
	CSjU3vVNl15133FSwGX0fSY1UDkQLBb/jRsr7l/uQK0H0FmURekEITW5zvW4tanb91ZP3FLMNlT
	fCfZqWmoXhSmFP9Ss60KKj0a07M4fEtVY6+AnU6A+fMRqqxfDWHY7rRWR4i3MT5xNaZ0LaH/H4T
	i0iaDV8nUcL/Vb9+fNUFDLey+SdX+kvpy7I645BjNL4A1xMdGAGI/wN6oRcE3jQq/qxZlOBuRTC
	aXDhSdiNAqQGa6ztLuchfwXCCkR4Cx4WEwmStaUtxQ6Otw84aQJSzVvVrW8H4BPRwkr9fxinbxv
	jUnp18e52n3t+UNuqWas8Q+KVxcYlz9Rr/ZKSVswchMZQNt2Qc6hwHpie4VKDGscWECHhRSb+wd
	OBADyr8gf7JAbc4Yuole4SLlLJW1Hkj1AWP9fktCpDZ/tT6M+cjZvXDeUIP9cRXvTMHMenjjHT8
	U19zY0swPSSLPF6fsr1Y8eZaBNe+fLX3ZKg==
X-Received: by 2002:a17:90b:590f:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3b5e067e6bcmr2449239a91.62.1796409585819;
        Fri, 04 Dec 2026 10:39:45 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm5270263a91.10.2026.12.04.10.39.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:39:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:39:44 +0000
Message-Id: <DNC61UH34HBC.3SM71DFQL7LQJ@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <jolsa@kernel.org>, <martin.lau@linux.dev>,
 <sdf@fomichev.me>, <song@kernel.org>, <yonghong.song@linux.dev>
Subject: Re: [BUG] KASAN: slab-use-after-free in bpf_skc_to_* via fexit on
 sk_common_release
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "MahnurA" <s.mahnur.a@gmail.com>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>,
 <bpf@vger.kernel.org>
In-Reply-To: <20261204141902.605584-1-s.mahnur.a@gmail.com>
References: <DN92M6I4LTVS.G22ON77JZ6KQ@gmail.com> <20261204141902.605584-1-s.mahnur.a@gmail.com>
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

On Fri, Dec 04, 2026 at 06:19 AM MahnurA <s.mahnur.a@gmail.com> wrote:
> This plugs the hole temporarily. Not sure if this is the right way or
> what could be a better way.

Pls wrap your emails to ~80 char per line.

imo the list is the least bad way.
raw_tp_null_args[], untrusted_lsm_hooks and noreturn_deny are manual
lists too.

> The verifier is correctly rejecting the program, but now the error
> message is not clear enough I think to highlight that this is an
> attachment point issue specifically.

Fair enough. btf_ctx_access() can say why, right after the "has btf_id" line.
This goes on top of the diff. I didn't compile it:

 	bpf_log(log, "func '%s' arg%d has btf_id %d type %s '%s'\n",
 		tname, arg, info->btf_id, btf_type_str(t),
 		__btf_name_by_offset(btf, t->name_off));
+	if (bpf_prog_args_freed(prog))
+		bpf_log(log, "func '%s' can free arg%d, marking it as untrusted\n",
+			tname, arg);

Then the log has:

  func 'sk_common_release' arg0 has btf_id 145052 type STRUCT 'sock'
  func 'sk_common_release' can free arg0, marking it as untrusted
