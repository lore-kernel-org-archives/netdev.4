Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329682;
	b=A4dpBBTlZ/rRa2C+qrFr4m1rHdmK0TJLJW8CMeMyCJTseuV9wMLiYMo1rrjpzvuNLshR
	 6eTVHo6fOACJ6J606m2N/aBxuG9Q817c1gbAIjWFbGMHj/3ixh+RYvjQP0nnzifwUEwLe
	 bIhan6Yk5SVKeEQkUCLv9hvRhLBrD/6WxsD0yFfpIrX13kSrTlR6ifbZCEBc7gX6NPB2B
	 g8b4jz4SXy1KVMkIrF4pXWYZBn4UIzUA0V09Zjt9GkojzeLl/m/8uhMSz7u+iz7kl2C12
	 Ej7vMbvqbTuD+nLSQ+nbWvKo+v2OofQxNtmUX4beQwm2EG9ZBW590r7AluDUN45cvbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
	b=uN1C4NCmRLDhu/9X4+aj6qXhE+87kIfVjrHNnycO8CmaB5NRqLMQPqWkcbiWglCA/kKv
	 ZHF5FQmfn4uze14OQ5jVBenobE+7EcO6/MlxW20IrQH5Uegrk539KF2iuKu33gJamocRF
	 FsL8DvvsBmg+3ni1VJKmZ67qokGUYieuqN3b8C0VsHkxjyi+rvq8+3OcpG0okQ6YrDErG
	 7hkva2uZ1tdpdZkzD4ekF5nGgA0sX2iD4b+C5y4iUa26+41qPwdT9LAzmYjFTsmUc+zaK
	 I8QV7C/IrqELDuz9tdSGdAff8RtPTsYWqzG6awtx8LCbiRYctoBXoVisq5ZknyESNGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaEpQ47u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C085606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C085606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaEpQ47u
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-677d35fd1d2so655355d50.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329681; cv=none;
        d=google.com; s=arc-20260327;
        b=Hj491OHGuOUinGILcXFKOfeveFgsQvtxyqCiJUf2jxyUQJd3bMr9jwpIYR3NJ2xdCq
         TlRquU4fFH9Mcvpa+Eu8e1QkboYuZnrHNwzarhfy3RaHkVi+dc7hZj+2zBlRn21Ovrv9
         lhX0m6usc/Rq5pw3pghJ6JP3TeRl7qNrHdm/6GQg9w0fr9jL59iVcDfdyJs09Nko6E5I
         25+4bR+qSHaIHsdnsXEjsoFFeM1+AHj9Cz8X/h+FjQvs9EwwNzjP50itQx6taR3z1DDV
         ipqZW17Faly84g4D2ljz+7+sP0vKsCxaoPxoD0QMbsLK0eBivvVqJ4jrc52yIJS3NUkW
         QSQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=TVRxkWDqdm5qVqf7DPjNcTwwtqnTQRtDIftnsoiGQIUPLC+5fYpvJQZBZjZ97cJ1q5
         L0DTP+T4teIUSLmSUXwphjeQAl42yv3TXxGy94YCod/uij5/296qtmehkI0lP5T+FDSA
         jGnjgMqPTyTsm4ywvor9BwHdtBrlfeoDXLHIyoWvppfQpkLYpWygPv1zrCgLCcT/GoUm
         wkwEOTY5YNS4L83yWgJbwce0eZ3PMkDTn3Sc4w2GbT7LBwWLJpgVxkFQZVR97kvzPVmK
         1sXKLJmoa/mkcCx+49lupMK3bMHgoWB2DaOeandRJrywqvJ6PtCoYaud8ScscWtZ3yVk
         J1CQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329681; x=1797934481; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        b=uaEpQ47u63VHDdm24l/1wfI1TTsL9wkYV4stPaLoOcSNC2aLSTpNYsHmmZUyAset0I
         lx8xMTklSxfPKB9lGto/dkQfEWacb7WZuGLOqOAWKqhw0AcvpzaKoNTjlZGHAqsAp98Q
         q65Sn3ertmMWpDYnrvHIFu+pqHRxgq1ujtj/oPCbvx6ZCTAAAAzVf0hmMO8BEt2XBqCr
         gqe4ywm2j17J/ZJTpjmCbrG7LStBmfgJsqgR+2r6kpspPJLusdEphpoa211Z/afFBbVY
         PbAmEEaYS7gGVcJTdK4i+IXlXprImgKlbNcKWTOeh6NBLHOuuV4zf5iDxQWBKTpgiHSh
         EThA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329681; x=1797934481;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlYr2OCmpl9psdqGkBo5agIDX4H17Qe7M0Az6GKOPOg=;
        b=jsA4bdvVMm5je+VymmmAqiZ2zq5FiqFMwCnHAFj9znu/OxkLUavJYJItNc3X6ZJ91k
         R6gwMYzrQWVhxWv5jRE0HFIHnG0StLNln6gi0ykx1sl5c/hru5ySanwhNL+mqA+pC+C9
         x0qrbxvWlnRQyk5bY7d+utdwAnpU9KIOHXFsns9XB3HYsjsU2PQZmyQCqLpOXMNRpVI9
         hhlA/ka7s1k4X7Kxorx1KtwEYFkLNQmDFYTj5DW9zpuyB0zLVqXFO4NUcBTagzBVV9Ib
         +iCsBBqCWClwNH+uzx9kIjfkOlb0v5mZ2csXf+jUKkHUCaLaMQoCet0vYf0i7Y2avRjm
         HZJw==
X-Gm-Message-State: AB4q+uEWsALcrgmWI9A8opZA52LrNBMGJOnzsXD36/LstdcS1W3E1GU+
	saaauf2O0t+hBtpnwVEvyJDqWsjd2ffLfvoLBtR5GFX8h7YP86iFAVAH/O2O4LmeYCtoeFY0y4Q
	9NQ03QHza36knJM1QeeTSirjCJl4nbCk=
X-Gm-Gg: AZFdTZeCpgGwOsfHmF2aHXJVlz3mQw1XQq5oQiwsk8npBS98fFA8dtQ0VuRAp9b/Hij
	Cuch7dnvOZAiWbNP1dgRT56jm+v5H1I0KnZkxHNb7YtpfTN4D6fWWkmCjF7SyH7XO19/M1+2ww3
	zAk7sKK4C7J/KPKCLaZp59MXYKMzPZWbYhiX2nubEzBg31i0LaPmTaLH2KUOQ1Zm9gW4w6Hfsxn
	7pdLxfkiVeafFZ6Z3nwoYV5WJprPLKj4iIB1R4BAz/xSnyN7tH+qiFL+d741FNCt6Njqe5uGsMp
	PwecZA4rv9Y4AWSdkzdpYcMgT63bo8ciuTAMtsU8RlrD8DfjbLWvFPnJyqEeIvcoSZE6/kJpb02
	ZftiAiEMs1SWK7INLzwMOVYa70dhpilghJOs/1z4u6Dp/hQqt2Vn7AusdVzrAPpw+pIoNCq0CJz
	NX24/WU3KYXk3Z10YH4td816xP58+aRiQ5/0EQEfj6BcI3WTgiWGY63JlSfTLajYuHBlelFPCHZ
	Gfx/I7v1/iIsCFYylGLg9JYuGJ8djXTgy5gd73l2g==
X-Received: by 2002:a05:690e:4845:b0:67d:bb89:acba with SMTP id
 956f58d0204a3-68067e1fbf9mr1761921d50.74.1797329681205; Tue, 15 Dec 2026
 02:14:41 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:40 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:14 -0600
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
 Tue, 15 Dec 2026 02:14:13 -0800
In-Reply-To: <sashiko-outbox-267504@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-2-a301d5ab45d2@gmail.com> <sashiko-outbox-267504@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:40 -0800
X-Gm-Features: Aa3M54rcxs5rlYVf6D5HNxlUWj2nugEbqFl4_uY2TTannDvYzf9wii8R1TZfHZE
Message-ID: <CAKb52URkGFwvPZWviqkJfUDDxzO6GoiVGQ9ssSeZGGsQrqLp4g@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 2/6] net: ethernet: mtk_wed: serialize
 hardware lookup with teardown
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can a racing mtk_wed_attach() still win hw_lock ahead of mtk_wed_exit() and
> leave the caller with a freed struct mtk_wed_hw?

Thanks for pointing this out. I agree that hw_lock only protects
lookup and assignment. Rechecking the ops pointer would reject an
attach once the pointer is cleared, but a client that attached
earlier can still hold dev->hw after the mutex is released.

I have dropped this patch from the MT7620 RFC reroll. MT7620 does
not use WED. The MAC teardown patch keeps mtk_wed_exit() ahead of
freeing the MACs on removal and also orders it that way on late
probe failure. That ordering does not protect the lifetime of an
attached client.

I have not reproduced the race on WED hardware.

Thanks,
Gleb
