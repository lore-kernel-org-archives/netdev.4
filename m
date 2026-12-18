Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592393;
	b=Mi128Lsc3euUG83kh/vzGY7153h2DJ6wZCl3H5j7Ln496e1kXJDoxpzAHAasWO0i4rQW
	 MlFXuBTc+IG1uBWvDRDEppcTyAnb5JLChYtvyORlAtDoH03n6z6hbjFoLrbOC/QsEr+Bs
	 VK4lY9y9wzgZma+6n8IFeq1ugv0CTztohMwVi17LeN88tVQhFmotDYm89OipxUAS0u3sR
	 8efZ6udbpsSs1KunQAdWQjM8iMCAeUR+aBVDnt+Vun3P/y+M9peBNEnO7ln3VvDi5VkdW
	 Bx9k90fMTPPB8rQ0KKJLqajGZZPCn/IcybVsCa+qSgmSmsRKV5pNdeTkZbBO8q1O1Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=sa5rDqydqZuxTcWFKChwF6a4JsO936UVSdADwFXVea4=;
	b=T+O6CCEoLC16d3dVHCMZj4jBwKJMhs18eyXKddUFENqKP0jVTb2Nd2XPmf7NTLALGBRT
	 QOOLzs/QXUWDKm1o0tReKg2yFZNQ+QP9eMV7BGjqCdYam8jIWcr0C02Vl0awNbH2dGl0A
	 XjAxgwkI+ly96nbfj+MlFkHPx2VpuEjVRd56zhvL709hPvCWsHA4QrZK1oCMXed97+bOi
	 8XnOh3VPJ0xXpOj/UvyGSrFM6L42jAJdZUqW778N0pRQ0/jcnBdYD9EMFG+LZhYQ/O6qC
	 2nk+15cfryND+Qu0yxeyiWzhwvpDLZOea+KRzGkqdzQSMvroz4rmqC6nZvNmjYCTiTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IngTQ8lt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BED606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BED606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IngTQ8lt
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4efdc8c20so13306567b3.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 03:13:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592392; cv=none;
        d=google.com; s=arc-20260327;
        b=X8K2E7jVkVL1EKLrdSseQ8XKFzFNyLJ1O7wb5d2bqNECRbsm+b1ttlMYDPuKnYraJi
         LCfo78loOzldHtmxS72Ftn5CNxFtGSlASJAeCVrVXQK7CSuKNMzFT8ePCDUHCwfqIo9Q
         ntY3zq6Wn6/G45tnQEIlBsI2sCN4sFay+vTVvVOA5lsn812SHl6ZfOLskopbHMrILLV2
         iDwyS+SDowq+Oa1gP3XKkz1ExvgcH2B6ZnGanQzBYN5GrFsU4FP/Q7dzCvuua+M7G2Hl
         +duMhWMXn2fBaN+i6EN0goZIhZepJ8RVLqIiy+JVa0BOEeqHQB4/TiVtqT1pYmJqqNNr
         rKow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sa5rDqydqZuxTcWFKChwF6a4JsO936UVSdADwFXVea4=;
        fh=CVfQcF1ad5YgZ8HocL/k2CnZeSiSaEMibMsZQlyUkwk=;
        b=WjfXBj8sj2o4tw9RawHHaAIYOCFQq2W08rzOVGiL9shbFVwzVGRH4v+cI4Sgxbfb2T
         IGtKjaPYdNX2bBwDiofTO6N8pcX89jq0nrvlt9Z8UYs3/PHy636ZihwBuGlTEs+1+J5u
         IAD3KuxtFz65Y4b/OhSutm6/2LHcjdXa5fV4OvnGr/joTT3muFuiqRgAL4VVx6QL/Xb7
         DJdfpTK2UIulkL/scv9ljw+1Yayd6M/0w7VEUfZNGghmBaDE/DH4fDNSk7svWePO5CuB
         /Gxgw+7jHTsLVy9AdIk0CBRd6piti/9C13USutA595PBXPvgDebx7hDYw3FUMlj4aH5w
         S3gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797592392; x=1798197192; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sa5rDqydqZuxTcWFKChwF6a4JsO936UVSdADwFXVea4=;
        b=IngTQ8ltxrqfUX+WaPpjlwpGit6nqzFA7sjRGG0+RCQlyasLWXAoPJr7vEg2y0Q74y
         RQYS0K25AQo+UHhG4/pJv3K8YRpzM6w7rLVFQaoF+2Yiq9059ynGkilAxNMJU/4F8f8r
         Xhe1EhnpWPauCmjrUk/gCQh28v8euoRP0Fx118uJgXiUjFE+jmXtZmCmBZo2gKW7gkY1
         bHrx+srZ6N9kZ9TC2DDSBGy+MFqZxoCPRFaKGr5p0H6DVL84b52+gOUBtB3hya3YmO8V
         5Ks6bctodRpRtJiyZorQ/FzStdOa/DPQlzlBZyKwlAaHA3OnNi4Wf9/fpxBOZUx9nuFE
         DxqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592392; x=1798197192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sa5rDqydqZuxTcWFKChwF6a4JsO936UVSdADwFXVea4=;
        b=BtAnrC+CPWYw+LcX0ep02QaVotnCO1QUNSb0SK/WqN66VmVxSd4y4Ok6bofsHuZF05
         rSPOgcqCJJygyB/rWhi97TAOcrm38lUJkOolb/80UC43uyP5EZxSSBSlofT4DcPRyxHq
         CrXyqwBxkF8W8Aj9DYxG+rOl3ARKGVz7RO6D55MKNuPr25cULDND38r+cWmstz3l/hsx
         Uryf3ip8gLw1GCgr0Cmp6WiOAJRyd91Aa/XLnZ4NnPSCFSUVu/9nRrjNBSY7BMVgKeRq
         z0/ys6en5KLVQobybeX3For0iqnZlStMaH06stEYlSNtwGJrSioRSY8fe6OSriA7VYb8
         2aBg==
X-Gm-Message-State: AB4q+uFIrXKxHzHZY/RKpnvizkwabhBkmkzCXSmqEukFRErOV38Omle+
	gjX6Mgjge9xqPfRu9oUOYpffMoEYMWv+SIm4LXUOw5mBtUEqZ83O/B8BY/Qm1bKkSL1oqauHM4k
	A6ZJaj7h6L5dK2JpMXM5OtsURROwJxAERicJjt5RJ
X-Gm-Gg: AZFdTZeZ6tbpk8xlEF/mCdOYM5fY81kZrdYAksjH6J9L0UdcyVD5nJqS36g3pLBXk57
	1JHVRB9KnuHlQta4swIzc+UPXWZMRr0xZiJ5NmXlVcC8rKnhQzVzweT6Qph9m3woQxNWVgOlBGD
	96Tm++HtwBEXcabllYw5u02lkJ8a+XC+uNRFziQKpMScJpHMQxNvJd+CZKmPJOK9m3BpNGO8o2H
	xHZL2JO00+uzOfO77BrJtuUybS7edbPSKwXSgZmQHqFzbUVF0hw0ylAZtumH1Okq+JsCyQxLcXy
	ne0v/evJthlWolhjW3dlYURIhSDMhrmOBsknH/hrwbEv4aDfQTZv/nN4Wzd46kdbpoMWS8YDcQ+
	w4cxJcbkRFH2Yfs1kWrjxTN+11MOMlvhwAUGUTEvONfQXPlHiwdjdIE3/t6ERjkwtbbDVZA52Z6
	NwDz8EpwIYGm45an+Q3suHI8KO7jQwADtL2r1wTNi2wzMOL3bJns4JINyHXM1fmIOIKwRW5C4aY
	HD1Al1eo20i3HBor0qVBYMXXuGB0vEfHnrVPv/wI8tDPH87vNaZ0D7OjZJNa9jcvCzqTYTg7Kye
	uzWk++2WQ91hYe1PNIAo0fHvIvFHWgZZEfoV7kUjzMjhD2uMPqlG1MXPr91iU3yOfpNt7dPMY8Y
	RuW1g5qurEZdPatsgD1UGN5q1JH/z/r0qcLowQOSZOxb7r3J5b3FjEQ==
X-Received: by 2002:a05:690c:c382:b0:8b8:50e0:9788 with SMTP id
 00721157ae682-8b850e0981fmr2985217b3.34.1797592391922; Fri, 18 Dec 2026
 03:13:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
 <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
In-Reply-To: <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Fri, 18 Dec 2026 11:12:37 +0000
X-Gm-Features: Aa3M54rULUTnWLgNfPQSgzfOntPrzsJB2u74xZp9OWRmRWbSH1eeDWEcv20Oauw
Message-ID: <CAC1t37KA7-0WAAV7=UnjTvKBc6DP7zEp4N+n0g184p464dgR-A@mail.gmail.com>
Subject: Re: [PATCH net-next v8] ipmr: do not drop GSO packets that fit the
 MTU after segmentation
To: Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	willemb@google.com, willemdebruijn.kernel@gmail.com, kuniyu@google.com, 
	sdf.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"

Will do the 3 items. Thanks for the review!
