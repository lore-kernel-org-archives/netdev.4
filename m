Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616840;
	b=JdOWRaN2K/7qfdOjwvCJ1K7FkEPsizlrfMeNqj9ObJTiVlMp6DdjPJLVQUmVwnPYoX+K
	 MRvEbtUh50bzvWup/x4zgqgKcijP913hpSrzoSgJ1Dh8p+c2kvaWoZ3/2sNIGlVu81RFr
	 0EFRreRHiOdI1D39CIAUS054cbC5fENAHrhajFO/UurH+IVUi+A3pS+RGoT3DU3jJCvXa
	 3qNMRJFVjpum65gki3B191XbQ7MgTU+XtMiVPXzn0C14oCJ0X0FVNFpHfEuJOqNsvzV7+
	 f2aV0bGFRWcPje9xTNIdu8XlKQobwKNMP51uGKapfKH/IppD6jG6Ni6PtiUZoNq313A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FZVZDn4YB1Pxfjx5ccgr8zyJ2xiDyToUjAB5XAnLN+s=;
	b=Weq+2adhClDVrRykbkK85d7itJXPtbVWNYirYwLba/t8s7Kr4HwGK3qTsknDVq8iUx7K
	 FyHw5JtqRN1kUZSRYpnD6xjjpT2JRUxDIXn733/DPkPJ7/lwRwNPPJifU8wDCqNZZyF1x
	 P0bRqL6uI3X4hYMYFoYVIiXtv2CzN9r8CnnX4pG8pqZj839PHSbMnfhSdfvnVMYU1WVyH
	 W8OxxxCDQTm5+NjF6Z7cK/wlofuZW12djNbfzQe0Abqhqcwn0GQJgpVyNp57Dgw6YnIf+
	 qPW9daBbvMG6vfaEuZZ6QDniAsY9nR0pd/+uyaslPg0qvlTvQugyPnDGRvayDoAVy9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FXqmzIZC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB5F606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FXqmzIZC
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680c0245f7eso1605657d50.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:00:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616839; cv=none;
        d=google.com; s=arc-20260327;
        b=XsCVUh/9M89bx4OCscsBErPOHzDs0NSlKBIH/5yEAu92sPXkDB7jsXw+JhCt0jAcIz
         qe8IFf4E5JYPEg5xounDM2km5nKHX6265l2B32UFQYJ6WMzWOC7+XGPlu5F7ofWiNp7K
         7BHQ8QuK0okqgvUtfLZYSjZuSihpDBwKpek2zogYxkD6cVxDIFUx88xtwdAvQio8V8qO
         PflmiwiX/M5ulEx9u8+8igcfCWk0ZAk3m1AVkZVMCAYZwWZZMt5IZK2Lnm461L8Rh//O
         +B9vGn29yHzrz8QkjZE/ZdmY6YD4PAIj2ISHndemlf2yTg6VvQowBPZiYWStzI4CHuVS
         Bz2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=FZVZDn4YB1Pxfjx5ccgr8zyJ2xiDyToUjAB5XAnLN+s=;
        fh=jAYb5m/PXa71aR9s1DF2jR7z+C5qOF3N5kw4g61SeLY=;
        b=QJbNVBiRZaLUiVtH1815gdrJLKSchF874DciSeIgng+CQMsEyIyIWS691bg6Rde/h6
         Ll+81NVS9Y6rBigTDbvFIzm6BfM+Ync0xU7rG3O8GX0/UKeDjV71pJwXvASbdv29xs3i
         WQ9X+cdvhdDICQ8G7jcqFIHgrNF9HdW5SojgFdLCkcPEOm2giUzD+A/RpqaTv8VVhsWI
         UtnizHFDqic1R4OwsIdbfIS+hQbSYYwWK/AwAxDbufXxzYYyWKwKvD2U81MOFh/vPDfB
         JghtL39aQLJ+cC4eEsoG9wO3fxGekZFz1/SwOrs2D8kb7Dree+ImEME/vJEIUUEpj6nf
         aTuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797616839; x=1798221639; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZVZDn4YB1Pxfjx5ccgr8zyJ2xiDyToUjAB5XAnLN+s=;
        b=FXqmzIZCYZ+mUYlTAhzrvyIj+C+9yyb1i22usv3yQXVdKQ9uCMUtvjzA6WWNksIv5y
         wcZDwl1GGvuTChx+h6TqVYjcukSWVNzIjME+uEUFsgtvDRMLrzOPnLlN1jpW/Q8+NeYL
         JDlhNuzPrpbjOErVIip06G1qdx6dWnvj+RjwI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616839; x=1798221639;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZVZDn4YB1Pxfjx5ccgr8zyJ2xiDyToUjAB5XAnLN+s=;
        b=R1HMQrFoNf4+Qn/8stZoh7CeE/QTfEnTYJHhIb9RW6vo5In+n6nat2gBL2U4s5cYA4
         YLNyOtUdxXktys+pHQYXNW3oJ8nfTfAeoEBJ4afrCxUeWRuUbYiG+bzUQMRVbjqWO1hX
         +XWI/f0kVc3OrXIWg/YUVsP8NvIxolToKDlJ0fAymghPi1ih0DsXS0rCnFHiabHylknT
         9SsULSgeeeKXgioA0yns91Hs8pDS1jwfE3VzAiOIjcteIRc43ZzMmAhUOSpLAGjLdmQB
         K39pyIed5lH8DV5juOkKSqWjh5TalbljiBq14eD+voNzALpLmI6uu86MbdFYlvw5rkoh
         0gcw==
X-Gm-Message-State: AB4q+uF/jPWcJrahuaksJsrfKpEXI3fZt7mt9nIUEzgtr8LkL9SEs9Zk
	qLP9nW29D8/18NGUteikr81dmLAZh4QrEV7bI/OZCdoVh4RHeOqIu+UBfuI7CDeFFfYYKTrp0pu
	FbADrLfMZo4k4/ZWzWOpSxUjzQZyJCbVnnchHcoEFhQ==
X-Gm-Gg: AZFdTZf7UYq5L7lxm+gdj1L/bUqfM1SiZie05sF9lTl5lz32sIglZqpStf1xgzHwN5g
	6LBZ5GqQgI0Pk1+jqwGdP3LDGIG4763csAB0n4xZ/SJwxr4OUEwQsvhLGk+9+7I3Fyi7Qqd+REk
	D86ndYIqHIUfGULCK6PsCqPlz44yGYzH2OE3QC705hZckIO0thWITNtU85x7ctAY63N6LhE3fZx
	Tt77C2K5Qjhwb1aIhebP/xzIrJuHRmXRtD73zH+eoFETTkSR8JUPDLkX3TgcaOPSfLjt2AniGdJ
	8GABqEXcphgMMfdeveYkpiS5ItnUTEse4vboIHJfA3cus9+S6n5DDI+G/M8ALCVGYiGLag6vFHv
	tXoPsWJcSGIlTZjFBSO7NN8AaJHM1THyPzJDWjlibQYoo0AyiCAiNm3lXCZkQS1gwX20YvtYXTS
	hy8SMv8EmlO3Px+GbfU+S3Z/4xLvup92B3hxW6gpYwLdHTe/lijdSDhhwTnOZTYCLGdTSb3G5UA
	XaW/+rgEcD9MaQPD4upgm07zgw5LDlx4+6KW/iwU20U0lY7L4bwRh5BcWKO0SF5UdjcWxni8u2+
	Ejw=
X-Received: by 2002:a05:690e:169a:b0:677:c671:56f2 with SMTP id
 956f58d0204a3-680bd5c504dmr2089053d50.65.1797616839131; Fri, 18 Dec 2026
 10:00:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 13:00:38 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 12:00:27 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 18 Dec 2026 13:00:05 -0500
In-Reply-To: <179722109831.3136.2747485702843712928@kernel.org>
References: <20261210-sched-taprio-v2c-v2-1-7042eb1abe72@certik.com> <179722109831.3136.2747485702843712928@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Fri, 18 Dec 2026 13:00:38 -0500
X-Gm-Features: Aa3M54oibboZuDdINm1syCU0z0Gb2OsTOetWCZNlMoMmy9jM3m-GrSCf0iZ3-q0
Message-ID: <CAFaZ9eq=mMMzCaE3Buv9jDjD1DrVQgZ3N3YpKnOnAHz-rGxmvw@mail.gmail.com>
Subject: Re: [PATCH net v2] net/sched: taprio: check the usable txtime window
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com, 
	jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	vedang.patel@intel.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 04:04:58 +0000, Sashiko wrote:
> - [Medium] The new remainder normalisation in get_cycle_time_elapsed()
>   (net/sched/sch_taprio.c:238-239) changes SO_TXTIME validation in every...
> - [Medium] In txtime-assist mode, when a future admin schedule is pending
>   (installed via rcu_replace_pointer(q->admin_sched, new_admin) in...
> - [Medium] net/sched: taprio: get_packet_txtime() retries expired oper
>   past admin base

All three were right. v3 rejects SO_TXTIME timestamps before the oper
base, falls back to a pending admin schedule when the oper search finds
nothing, and moves to admin before a retry past its base:
https://lore.kernel.org/r/20261218-sched-taprio-txtime-v3-1-ab3d6f3adc4d@certik.com

Thanks,
Dickson

pw-bot: cr
