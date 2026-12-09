Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787972;
	b=REB/IL5vcSctYlNSd5rewtFaR523FOEwzaassMxR3UE4tePtoyiJ6nIsyypSO1WeKDST
	 qKfwT/ldKVpEE7yzix1Gb2CwJU+gp8KPyHwTZ4bxZjhLEf6dkxeEv1exSbVMgDjCBHyS+
	 T6u+xhqm3r/Eeg/qaT3TYeRs19Cdkql7DKdHczoIGd+H23s9umkU8WGaZKoc/OynBc0m9
	 9hs1xPKk9i62U5HG9pnjYXdqtOaZsPYxCwAtALGgXZwmF3umyf7+dLZ6KwjCxFW7wHlKG
	 k3TKXKve7xKsl7YEBK4fph1qIsGU0Q1Pz2S6q6wpcupwAvZYlyUsdOVIdA+ZIYrvCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NyoRQaevC3T39GATcfedryMLpOGQ/WfTZyKnflPTS38=;
	b=Rf6aP0jh2i+5ajEwuxDpbqPif2cvYWBagOSW8I6O0IrtMO8dSZ9Q5UzLmYnFncJeXF1d
	 J6PmafhCJfAhyEMdpATokuZCb1/R40nBpO6FS/iE3mJUutGJzoCqh0q7MLpqU0RRKWI+E
	 BOdGSLGpdc2BJxjZDKEcP6Hxkz2LK0rKN0+OOL/qmJxvB2JMECP8fRoLTjX3n/yf+YEti
	 KqTSnl2OisJPbeiCUKWKjT2sMCo1RcfG3jcP5QvbZOTVheQTfNlgyAmGEVD2Pg7vN7onL
	 0OkHAWl42RYkOq9C5I6+vl6Sz8z0xPv9hJC/b0cYtmx0zIxkKZN+VZDiPHTUp1Mb1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ElW/Emnu";
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC16606A320
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC16606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ElW/Emnu
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921de759a01so7886636d6.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796787971; x=1797392771; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyoRQaevC3T39GATcfedryMLpOGQ/WfTZyKnflPTS38=;
        b=ElW/Emnuik2zjLdqdZAfldfys6Rtdgl0nOm57urfYsgxzqO8ePXNOCt1fGlMo6+Epo
         v9awOoi9WD/1aZ43760pyFmcPDn58OPEvvMZDubN9jPRYSTR2W6f+wwlk8v57oKCa86j
         ETX32eu1JZLoLmG3DjXrAO+K8WA0WK8YnYZvlUrXOT6om5KPNxCsNEmtmF/Au0FF+gr9
         jrslmbiZ40Do7sslXUOFHcSXc530O5JokWiRhkLxW3zsvCdV7WFBsbGornJDhdcqLwOb
         NKM1lu3A4TbG5krdQjBwthWY0aIJIVl+fdtBZsIvUvY54LkIzR5wBO7ii60QRvrStfXM
         kgLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787971; x=1797392771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyoRQaevC3T39GATcfedryMLpOGQ/WfTZyKnflPTS38=;
        b=R0pJvDYspPRGQ4PJ+KHUbR74o8g1Vs8TfJkahHUr8fvMvWdZDFZjGeW3pxY2i72gZ/
         Ubc3jZKk1O8sfkxIIMp0jUpzq/bJeZe0x46eNZo9WO2lN+zlC63enJh2dAGhLfNAcJ0b
         cpwfp0abvR4wylm2WYK7ymiIFtWmuIdD2eFO6epBrnX/Q6vhSmmKv5ALyEtc6yx87d2Q
         vLy3RQpciadDmhyo2+Dp5wNyplFUJ9fJUNu4/k1bsufzKL3oUq0RIHyGPdgjmCGU+o0g
         6nW7efMrSQ2oHVo3W+im1RTDJ+AiX1q311Q2KrXuu5vE2OGad+edQf8zHKxK5/OVMCOk
         PauQ==
X-Gm-Message-State: AB4q+uGqYm8z+KpAicULhP/EoiBZ9P8Ozh3Fx2jffdy/oz0O8KTN4ZxE
	mpEph8dmPwG76dvSKe8rAl/jIMAPgJS1LnGs+rNRj1K/YWbbqleOB4Qt5WjcwFO9dAEo2O5m6qf
	BnMwmslkOAw==
X-Received: from qvrs3.prod.google.com ([2002:ad4:4383:0:b0:923:aafd:bf10])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:3d99:b0:91f:289:5ea7
 with SMTP id 6a1803df08f44-923c361ca3bmr20823166d6.5.1796787970753; Tue, 08
 Dec 2026 19:46:10 -0800 (PST)
Date: Tue, 08 Dec 2026 22:46:10 -0500
In-Reply-To: <179618099162.3305.14943192357429817825@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202030600.416477-1-thnkslprpt@gmail.com> <179618099162.3305.14943192357429817825@kernel.org>
Message-ID: <willemb.7fcc7bc44560@google.com>
Subject: Re: [PATCH net] net: mana: Handle CPU-less NUMA nodes when assigning
 IRQ affinity
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sinfo@kernel.org, Avi Weiss <thnkslprpt@gmail.com>
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="utf-8"

netdev-bot+sinfo@ wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Please respond, and Microsoft maintainers PTAL
