Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512915;
	b=C6l/8B6oiJK+PTfSnp42Zo/7yYIbB6T+UIq3Rq9W3bF0AHRfy3WuoTgjxroLvOHXaQak
	 qw+aCDemTlw5i68ubomM5chLnpbydBMTCccMIkUgLbvPC/jaCaLRVKyclNtxA6L2Bo8Wk
	 Dt07CeGDPwzr6EOW/FVyWB9BCfkIYln1eIR623sJY5TLiTZwTwxZu8kr3RD/xD2JCrkvB
	 EI5tDoZ5kQWul15brw6f349s4zoClU+TKrei3JZANImXzA4eazXVzlL4VaHca/VDfrIHt
	 y/SlU1BJyTLIV6cHYkBGYmuaPp583XoSEp7VAGjFLNml7UjxZ72LkGgSOVqzXYFbT4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
	b=aTnYFn4d575nazz/l26trXrYI8XRMr80cUFX1QETvTVXAuefHE1TXy4u1oXGbq8vFyp8
	 56Ef2ksYAMPiyZTEr8Hb57eAy/fDB4nYX0QSHbkdbS+lxL4Y9ddBvBUULBPRhNHP8e1hM
	 VJUf0xWnNE7J86LSCySDhU1ehmMcxwYrFqExicFTBaTEkrVvj4zbWS5WrHT7W9XwN48RS
	 +D4B2H4Te/ymzU4QPwIqiXm7sW8F8/Oluf0hkGdinXAXWCcHDvBbat0dd8eSeneFaYJSZ
	 0Q3imS7OST7ISBZumCCKFyzDQsZB/OtiE/pVblkrLD+fqpKF2yES4PbfoPcRdZ6ADvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=CKbxVQ13;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79B7606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79B7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=CKbxVQ13
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-74ab99038afso4880133137.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512914; cv=none;
        d=google.com; s=arc-20260327;
        b=GO/3BMqbDJE9/zH2MnAlPtgS9WDbNgnbWeHwxLkQB0pIZfyNLC/vHUMnzUx52coXN/
         bCYWH6DiFip34UUkkfEUGetysriv13gEbCy1kFq4fkK/xP4V+9NMGAS1RiHFBQDmKll3
         6Jl02ba2wxr7ARWajflNdG0Lc9rf23+WAXtqkPWZ3RQiteV7clKrUPvvRx9vwo4S+mW2
         H6J2N7tYClr8PI5TqhYuKIH4F3n+NB7yDBwdOFNk4JxvwA+EvJEJu8FNWsUKWRuLuZ/n
         bCKBxbE6LRoxHJN8lUppks4Tz3gDgViGq+8ueUfSgH9JTALfol8aM/7W+xrpqD06hShD
         QRNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
        fh=pIaHe8uaQA0+kakIo+tSz40Cdg0DZ0PXZ01BqI/47AM=;
        b=UW1tf3uBssW0g/wJNQ3tIAV0BcRVyeyGsfvrtEN3xd/cwW8mrOHjLTh2le32be4OVl
         ZbszArmun6LzUflZLj39vTL1RpOp4czok+mwHhU7u6owfIrXFHKdgIFHysceQzfugnv7
         k9axtozRuZzK59KHSVKbW4n81fwaadYptC41AzjIFfH1NnaNtcudv8ibQMHqFErCTtSD
         pBURgYJjU2iycu/5O6kxzjVpBxc+IfT/Jjm60JnLFDEr3fRf8wsRAp91V+CceljQ1ZPV
         q9uEYwS4kBXPdf0YH36XEqW1kmaHeTD+QkwUFStJ0cur37C/WCxvLNVdo46McXEaf5Vr
         sTnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798512914; x=1799117714; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
        b=CKbxVQ13RIJOgfhmoL3dsflOYWlncLGgF1HqlMLCnt2JpjESHrqZ+spQRtun0xRwtX
         Uif95MzWbUpWFJlEYEt2mEnPzgYmickLBfKmsYXvB2v34YIgjay4+QcEBja/CoV+ecau
         LyrhxLPEjMM2nqUNtRqJQ0URXRChehFM1mVgI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512914; x=1799117714;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vlGtkmquE36MOwC+zbNCPZJ/+Ue7SyOwRG2KceTtIis=;
        b=g0mdpQRNFsSDBtrAflqPTVE8TD7NsVi8GJoThon1Fxx3tKDiDrkMZCJbwz7miO2hhv
         1XT8//ohUOoQtQR8AFl3bIKZtr8+kaEV37E+pkmJZjLxkaZkxrAdQFiknWFPy5unxE2y
         ijwKHGZf8INmCsvidcbM3T+6RH37NorvKRyAyeTD9uGtDYJOaUpy03leDd0oK3EXdRUf
         SpPoM14bp6CrPkDGGPueQA/aZ/KyGqBqtdRTALYkUkDTP8LtHaS5vQYQB9x2oo/Q8BFI
         egw975qOdbHWB56CRukW7/ZsUb3U61e4rjOPth6ymRKtike3gyoysWEaFvTylf+/RYC6
         4fSg==
X-Gm-Message-State: AB4q+uFqhi05UkkDINMnx+NKzkGQ+uo1/tZzyGUTKRqFjw/CAc05TaVU
	v/uFjKVfnVxTCNcpsZOO6k1wF3OAW0K1EMMx7eHm8w3OH9IjUGbYI0YkJWwgXvqdNVD5ScFb2/9
	xClEmKPWGa3WBLCo6NC7DTrkt50Y0w1+jRWQ1xE1apg==
X-Gm-Gg: AZFdTZdOxsody+C8rnaQJSpi1h6zYwZLL+xb675+lLsfpiIzGXVTs57u6QbHDcY1T74
	G3Za92KyrzBk+5BMID9TfgCv/pZ7LC3DOG6N/tM0u0gQ5PZJlrpyDeOxcEi06B4ih6cWANw2vXt
	Lez7ixXRP+yksWcMw207wSc4VAKUWnmp3q7Bd04PbNVCCON9emT1NRTT+OBQ+a6hECQBIz5axHW
	dNwASCj/rhxXk3F6iu4aCGR32ZPzuMbXwSWbildlgWq/P3hgmV9buZIRPuGuPaFzxmPs5ETw5fM
	k0KUT4fUAuziQkI+Tp/RMwCy9QTrAj6v6oN5wFyUNOFMIOftgWw/aKwxT7i5C1l4tb9sLVOreT/
	MiA2Ctd3ndVMUaEg2o9mvshu9tGWHj38c37ZGXaasEnk02/632q8XcauBA49YKJ2QZCzLy2g+JQ
	HdFErGJSMkUwZgOj59864aYboOKqOi3c3uE1TJU+Drb9tpAcTvhVNNMEyRvX/jzW61KFQt+G2Q6
	wC1MM3iqND1Il+8K4dGShw9H7BTZ9BD3SyHMhqjtGe+VWv11INmKpz+vw==
X-Received: by 2002:a05:6102:2920:b0:7d2:8999:7393 with SMTP id
 ada2fe7eead31-7ddbfe5310amr7257979137.2.1798512913819; Mon, 28 Dec 2026
 18:55:13 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 21:55:12 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 21:55:01 -0500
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
 Mon, 28 Dec 2026 21:54:38 -0500
In-Reply-To: <179850678599.2435140.9169087005220362230@kernel.org>
References: <20261225-tls-peek-rmem-v11-v11-1-f2f0400f0f54@certik.com> <179850678599.2435140.9169087005220362230@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 28 Dec 2026 21:55:12 -0500
X-Gm-Features: Aa3M54rLNBSZx92ZHg1yMyho7Lovioo90hFAeiUrFmiNFrPm0JpkrX9xAq_NByw
Message-ID: <CAFaZ9epCK==Rfi0vj8qQkQBBq=qRczZUt-RjK1OQuhubxdH-fw@mail.gmail.com>
Subject: Re: [PATCH net v11] tls: charge decrypted records held on rx_list to
 the socket
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ncardwell@google.com, 
	kuniyu@google.com, vakul.garg@nxp.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, matttbe@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 01:13:05 +0000 netdev-bot+sashiko@kernel.org wrote:
> Sashiko AI review found 16 potential issue(s) to consider.

I checked these against the source and the three High ones are real.
The limit can end a blocking peek early or leave it asleep behind a
closed window, and peek_and_splice should fail with 64K pages.

Fixing all that means more code than this leak is worth, so I'm
withdrawing v11.

pw-bot: cr

Thanks,
Dickson
