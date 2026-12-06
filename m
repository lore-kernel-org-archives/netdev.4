Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554205;
	b=tQ5bT18BLpVrKqVDn2y69iq7RfneP5JEgBXB8tzSzLx9B5vRErkFOKkhKLkQg3Pncwms
	 793SZge4HAlExcWcewiZ00/KoQw+EqcWhDdanGP+gwZWGbdt+/+3jN+NJwCWBZK6zZaik
	 1mnUuVESVbx6/0mNUMOmdeoNco1/zzmxexe9syq8eIIiAdH5oSN6SjEBSxxvuRO/KnC38
	 UdNqroF6jwQom7cWhDV2YOXi9sqGuYIo5KrKsAMR7eCXuR1eueU+kwAsL6uiS7fBXyh7Z
	 V6P0csjepFgALmyDWQF74/kK0Lw/zE0tzxTUVJ1yWRs+9I36SZCxVTUAHdiJIbVIBsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
	b=EavUiGDf6Lq3Yq8/gRV+LH0+bxs2Ho78X644OXQHy5pzxG8bbo0H7+i70UuQj1Fr1/WU
	 kOb6XCibUjpv42qfMTCYeqwP1VB6yX/JQWWICMLsaNdbxRSShZWsHsVv8UMgPnYrzMXX2
	 YVyq6WO/pzuzOiT6UjG3Zk8TRIDXr4aVn8/6vOwoL4GP3qaiIKiH3l53tgXosZ1jBPOcU
	 489HWzrXcllU7LJ8kALltK7jPdK1beR2MPsvZrYlGsOBB9Hhscbrs5FrPHihi43XXKv8J
	 15OL/qftHu9+DfJIlUdthFYwWBLtzu+n+cZKvujA/qP5HUOM/mLIoYHfAwrPUPFjUiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8awyOJY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F867606A32F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F867606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8awyOJY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2658931e87.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796554203; cv=none;
        d=google.com; s=arc-20260327;
        b=G2uqv6vDU4rafGPE45pCrMoNYvbZl37yKVURwlkpCvBDdAeUgooQoiLcALsqQpw4oU
         RkNEDe7gSAAkgM/A8ItqIZIsfCZ6zQLxIUNwNzP0rFdun8K4pt4R48PkBTPygDVbcLY5
         Q34yoW8lzE6VDs3MUQKdBCYTeXycRT2QQlH04DCaeGewv9uY9delMF8DzHdkfk5A3nzf
         3vmZjE09LrQRiPtLncY9+tuNeqwWKQq+deetPG9nQmLX8jRCslxpMhOTH7akA0Rt1oK0
         uiu3KARfrgUUNouIDt8M9yPGmB/GMRiagXZdXX+sFuaa0bZbaS/GG2rvtiWmn6MNPm9N
         misA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        fh=LPY1I9iCzutzC0O7L8nUTt+Z/I1xwtfBVj4nlHzhPa0=;
        b=Z6H0Ql8F11AEoPx7L47tDe8HiXGjwBy8oOy8vzgEgPVdj7lcamOg4CF5nuYOPgvC9N
         VGp/VWyIYC60KW5SBTisaxYPoyiMKjYlm2f6k+pGWvmoKOz0IWcx4KbGG47mwwgFJ2Pd
         4hzG2gf5ND26oqCbR07hTyQKfk48BUe+wy/uB5Yu6GBIMmlhs/HDDfKamv8RD1u7H6hy
         Y+GvcTI/OYDDny6DMajr+kCmf9thaFzGrFHBbDOH3RGJEyZU3z2kO0vhl26Vd78aBgo9
         gH/acfUwxNERRJPVX2tHJCNnSJeIRWvRNXU1kGtrnpzAYiuFhlLLwrr5q1IxQzcmn36L
         gsjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554203; x=1797159003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=b8awyOJY0kFpt1pVj9S7Y5r2Ky7m5qWPlC7NrYlb6j8u6jhdT2dOaxYg/J6zyHcoD1
         DReVeE3aQFWnLNHHU/qiJUsUdheaCs7WPVsw6LiR2Zqcrc8FKlrArE/Q73EnckHIJF47
         5ZvOr+OpxiczTSmKlYhfhwO9Bejk6R3p5rFmuIYsxU22l7UVR/1oGNM15hGpMaUbnfe0
         5nCDFphSy/jgejE1NJtyNWaAv9x/s6TAkR42PMzPVK5Un/fe8XYY1FDodeDhnBnG9K/c
         88PvTyCZo6pirB4d4x0ERaRaRMx3UllnXAb4mLYBNVje7JQtugmo+cLUgQVgGy9zUOLR
         NRxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554203; x=1797159003;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nUMlH1UDSEjLkdl/Ga7N58IsrjDvRJnWN6/dV4q3kh4=;
        b=AMdBj/rVfZfGGpR0BSYwUuDAVXJ4/wt3XE5dgLEUsFnUJXdjWMC8S2Bw7iO0P9pPDd
         sIqXv0b/xb67yvOfoBjWrHwBZrpCxK/c9LK/KLdgq0W4cY3iZ8DIfHZ3wxbEzN4a7oKY
         27alwmv1b86ukl+J1b7e9rDkqusF5cRneKBUnf1mW2GySmUI++gT3uFpu2QgitFLIV+n
         EfE+wV8x64v5KwrRfR9vG2E1imnpZQsm2t2HJ27fhk7KLUBthfgVfZRSJ32YxXqLd73a
         y3aIGGxYTv0iS+qqWqVWR5X8QE4gstZv5dXNDnUReajMaz02A0/m0ochqhPs8sSc54bV
         IhIw==
X-Forwarded-Encrypted: i=1; AL+hErHLXnwNIAI+NLtkOaFkt/vam5sWzVCQrvERxJZmlTuweCrt8/L4yvKrsxMq1dK3pZw/oy5mRNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE03MEDKS3VAfhPQvWU0OmPQQlu1De0QWIODjfZ8WjccKNzq4QM
	TVFhfh8XTCKwh3+GCVcY38/wiNTGkAivX8WwFfGPwnqb7zrgGUb79/lT1xADZ7kXbCbbTTrvtri
	U9+CrbguFuSXnlpWgGSmdYeknifo1Jfo=
X-Gm-Gg: AZFdTZcLXfIhUsvBYj0rkFVMM7QxBE1WZeeKwxAf7jfYpzu0VEygdoX/FfQzGR/uAHf
	gqEEp3+cmoaNkhIwhDOuOLJaYa8qMmIbG1NQiNtk/DghUW5CoooKmCSP70z34XQ3N0bnf2rcieq
	dPt8pwJVUw5WiuS/VAr3lK0FLp/t2CXUxp7DEfIYAX8HcLDR4MxUFVd90rYKL0ufPeHIRTIddD1
	m5wkASKikV0iNaRA0TXSz8jQlDutFrv4zony27gPAfi2mK5UmveJOTkvmysxivPwsxZkZurmZnD
	eIdstKPYWGGNsidbWRKoiIWgezYTok6Jgsr4cUlPgHiVOMf0/2Smrp6Jc8mqJRgjmfNqiSmr31Q
	j1joCmsGynxgCT6LItOMPkSwWY7ciIURine8HiiDlpfZSXk1u1TFBlpdgReMT3/T39bd0M5WYnr
	qhQu//i6BBJS6mIEcDFyHSPQGkt5yIEpCx6kAG3HSc1XLHdv0gCuJl3G39C4apWkhgHTGEGKZOs
	cRWwTXJ8ngssGRjCJ9/xQ==
X-Received: by 2002:a05:6512:648e:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c399f9d6ccmr254435e87.22.1796554203169; Sun, 06 Dec 2026
 02:50:03 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:50:02 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:33:37 -0500
In-Reply-To: <179645387999.3146.387259976163135946@kernel.org>
References: <20261204060656.503-4-luob87709@gmail.com> <179645387999.3146.387259976163135946@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Sun, 6 Dec 2026 05:50:02 -0500
X-Gm-Features: Aa3M54o__H1WMiO2XkzLXnfL6S1np-VhuaHSsayJ7XH63e_6RH2YQhdh2_ORG2U
Message-ID: <CALa7h7G9BLqDiwqDrcs7P5QQKkXRxRSuPw04tYnCZ8sAVeSMCw@mail.gmail.com>
Subject: Re: [PATCH net v2 3/3] nfc: digital: stop works and drain commands
 before nfc_remove_device()
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, krzk@kernel.org, 
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the detailed review.

The Medium issues in Patch 2/3 and Patch 3/3 are legitimate and I will
respin v3 to address them along with the Low-severity fixes:

1. In Patch 2/3 (nfcsim): I will keep dev->up = false after
   nfc_digital_unregister_device() so in-flight digital_wq_cmd() requests
   are not silently dropped without invoking cmd_cb(), and I will update
   nfcsim_link_recv_skb() to also wake on READ_ONCE(link->shutdown) so
   disable_work_sync(&dev->recv_work) cannot stall for a full receive
   timeout.

2. In Patch 3/3 (digital): I will update the drain loop in
   nfc_digital_unregister_device() to free cmd->req when !cmd->pending
   and cmd->resp when !IS_ERR_OR_NULL(cmd->resp), clarify the commit
   message regarding the in-flight cmd_complete_work UAF vs. defensive
   drain reordering, and fix the first Fixes tag to 59ee2361c924.

3. In Patch 1/3 (llcp) and across the series: I will update the first
   Fixes tag to d646960f7986 and fix the From:/Signed-off-by: author
   metadata.

4. The pre-existing issues noted in port100, pn533, and pending_sdreqs
   locking are valuable findings and will be investigated separately as
   follow-up fixes.

pw-bot: cr
