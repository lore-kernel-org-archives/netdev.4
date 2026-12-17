Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471387;
	b=2E8ynD4SVEGjmsIgilcFCyDdaETAwTHDfonu8S2cpX/OZ4khL4isd42DKwcxeYEKjnml
	 mhtQFBlHnzdvzUjQIeznxqFkviajUDITx8E3l3+hAzhtOTjAmmp9uRKlST1NanAIrvJ53
	 nNUn2EHX0F7rZVL2TENCjX4mi0PAhwDgLnvEmcokQuXk69ncSM8Jy1BYtWlNd5Q1pGf2C
	 Y3XN7GpGt3fz8AzAaUQaI6VTB+se1/+2WfqtsnRaScy6AGlkSw/lbgfxbqOiRi5X4lGnU
	 TfAQeiLEAUd5lvpCter2fxAj7LAqs9GL8L9vT+Qr1SMINjN7sXLOsN4xIJ56ZUHxAdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/n70FC0UgfW1vJWTeawp3IOZ9q3434nTjhCXO6cobm0=;
	b=W+lZm9j7oEWeVoWPfTYMfXqgAh5SoBHItgzJeWnr/zn1naPQ1rCcnqAwWuGZq2SPPo3i
	 ZFu6QpeVxSrsVPMVuEOEeo/ZmiOLHONVF41yFfq8c7x8aexte4d08gyxbexVAGTjUH4lL
	 JiO45e5GF/CVZJHHY4/bjnAVGVi3VMOXWR0jn5B9jR6dZkcXIs4j/sh5zXAfSwqeKj9+P
	 etTb11x6ZD+14Mah089IQbUAuCYjiL4qkERHxIyM4+XWxuPCRnmZTRc7dPwZe2gHffkgU
	 7gu01lmkazPHj1KNC+vHqIwhRa03AfWcZo2EDGPZIrov3yLUAu6BjrFR0NhRcD0I/aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SgYRzdQz;
	arc=none smtp.remote-ip=209.85.221.197
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40B5606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SgYRzdQz
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04b064e42so54226e0c.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471385; x=1798076185; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/n70FC0UgfW1vJWTeawp3IOZ9q3434nTjhCXO6cobm0=;
        b=SgYRzdQzJdXCaBoFAusEOsjCC1pMQ53SmeAigbuRWvxC+xz1JEd8rXAjZ3h+ikH5tX
         AeLhIE+dwmJA3OFRnpaTnTC1MgHvc7C8dczJ4ZD2JxeVRSDrz8H+bfV/zWKyd836BWFj
         r0Nwj5JcnWXmEINtu3bwyXkfB3+Fen07QSVcu2Uh0D+mmL75BUpl+cUaUWuBW+Z1hov2
         51iJSIH5pktyE/omTcDBPaco70tAFkpQt4qfRQSv83ZDm5mX/sXmORgPpv55mvCwy6PP
         Jvu61dws9ktARlmj0XjeSriElfEkiuMMsM7mqhXGZLdlFietWgV+Yi74v1g38aNo85xE
         LamA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471385; x=1798076185;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/n70FC0UgfW1vJWTeawp3IOZ9q3434nTjhCXO6cobm0=;
        b=MUxgvsILCxtnC9WsemB724hNmxtEMymdIEm/5NziX2eobHiA3LDOpqGzua7dHls+lt
         NW1PRkY2QPS0lvcvMtQAT8G8skKMJJw1Tqg0g18xNQNrlLjj/AkoqUIov0zgHIOwsh4W
         o9C+n9preC/vvHpXpvDuY3HubnfRqv9mD37nC6Qxt4rWyhS6KzdfJBjtq4woihnjKyp+
         8oUFyBaMyCN8YrRLza5cAM4Vf5az0G/byaJnIO8Mw5mnhWcLdx5QMbViLJ7zqSoRWHWe
         0PwbOx67dsDHGyS8BN7kTVU2BxGQlRPWrDg5Q/xj862PoMeMPdHDCG6VDqOqc6WrxRnK
         wXxQ==
X-Gm-Message-State: AB4q+uHPm4n+QcDPccsjDY28GCKaMP32H393yeaKcwX30WYJvtacYQ4T
	ZBc5hzor9gsS9Lx74oRRiFhA2EQ07hLzmSv2kWeqxi0xxFXq4l5MUIqgSRmpXOmfUcEcVyPk436
	56lC8Q2b78g==
X-Received: from vsbmq23-n2.prod.google.com ([2002:a05:6102:8657:20b0:7d6:40a0:bca9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:2b89:b0:7db:13da:e31c
 with SMTP id ada2fe7eead31-7dd6c356ee3mr66060137.35.1797471384637; Wed, 16
 Dec 2026 17:36:24 -0800 (PST)
Date: Wed, 16 Dec 2026 20:36:23 -0500
In-Reply-To: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217013623.622920-1-willemb@google.com>
Subject: Re: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate list
From: Willem de Bruijn <willemb@google.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Kory Maincent <kory.maincent@bootlin.com>, 
	Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 12:50:15 +0900, Carson White wrote:
> The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE lists
> class_num_events and pd_dll_power_type, which have no corresponding
> substate enums in the UAPI header. It also omits mr_mps_valid, so
> the generated documentation lacks the detected underload and open
> connection values.
>
> List the eight substate enums in header order and remove the repeated
> introduction. This leaves the PD_DLL_POWER_TYPE state unchanged.
>
> Coevon indexed the enums in include/uapi/linux/ethtool.h for comparison
> with the directive. Running kernel-doc -Werror on the updated list
> produced all eight enums, up from seven. Codex assisted with the
> comparison, the edit and the commit message.
>
> Fixes: e46296002113 ("net: ethtool: pse-pd: Expand C33 PSE status with
> class, power and extended state")
> Signed-off-by: carson white <carsonwhite060@gmail.com>

This patch does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v2.

-- 
pw-bot: cr
