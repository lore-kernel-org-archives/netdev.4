Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798895460;
	b=PCm+vaGYpYkFTnPq8/G5QdJBPr5dFTQsaAe+WNKhajMfe5n1qjNcc7itwtOv9kCgMDFK
	 LrB7b00xk8JYjIvpWVU6qd2lSSaD4ntiNatFBR6GWXVFHCeMtOzBiFarPasLFqz/D9B2U
	 KuVniUktAHEdt9lteF44F8U08OQIXTHPzqyVOTRnoQyNH09IpjAnD9zJ4rBHonGU7NAwj
	 xuD4HvDaTKBUnhuFvO8daLYtxyguWjjnvldBRzFaxPKNM0KxygWg/2aL5NSxXTTrAczeC
	 1dabeLMOikPGt/Hm/P/AX7dWYK4Wzxs4AeFf6oIGcLnJW/YGWLqFML/MVkIt8hwbA5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
	b=f4LUBJgaaxuncAT3VLsU7IELxeaTa8R7Iw04hSU6aeLoCwGGmHWQyvvNrIgxbAwLS+J1
	 g5YCJ0M5dbN7rOaL2tVaQzFDahaqts4kf986KuOMqYw1C47C0jF48KGU3ZD6YWIr2nZjj
	 4HSFEFq626r7f6sU2wUvO67nqpSijI0lVVd97pDnesFPbZ+llu5BWTOZDVcYVp1H2g5T4
	 8DjhgIRIoLbn6aAs9abdM3ZbWvSb5WoAQU5Ap1QMh+bs/p8quePX3aviECcvBdr8gE3O6
	 2xDarqrgRYE93QDFAzP7FXaNcVZJChwBiXL50PJOeJdOuX2jJjm+67ax3TXey6R/TjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="cypIY/DQ";
	arc=fail smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19000606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 13:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19000606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cypIY/DQ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56241d72ad7so1140421cf.0
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 05:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798895459; cv=none;
        d=google.com; s=arc-20260327;
        b=d+oqJM1EQQB+WGPjWACFH9OH5XnpITIPVD+1/W2XOsIU6WYiLphqHeGlA9VPM8FWfu
         fFAgc5EGQnRsZR83NmRjM4CHYgLftWjT/y0XJNAFp4HABm+3MDiFSVIKaQ3lEEQDG5Jk
         MsPThJBmc1zPbJ9XQA7Fye9q45CeA8Y26qtyStGhccMW2wLGz3b8XvCBXdQ1x1eQskgO
         9EoCQI4gtiTFbEF890TJ81/+F5dYZ2WR965W4zccctNfweoE76s/7sMSofxseuetUy/l
         mYYAkHvFDD6A9xjpUmNAlksbyxKauzlEIncoN5M4MSxooIcNDxJSXEJU4/13Q7/Y9p5d
         771Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        fh=MoeS61R28xz+ulOm9Si46SHAIYg25TsZ7tAFajl01bI=;
        b=cAn8anHIX9u2LYR3NXXA/ptSIL6BAddvvhOYD5KGpkUfIZdq1E0HM9d2GyLbvN/okQ
         iIBWvr48e54sdnjm8AZRAXJrpmC0MI1LukkIQJtPfOq/jfmkcx4aQZRfXBIEsldJortF
         0feDNQF3E+VWAeEux+mG+H9fPuCETSZ52U2VgCApKQ6BmR99F7fWXVkxqJYvboKKYCzw
         x4SwOJOhrfSsggTeakAf5C+9IZIeTesfStLe0NXT6TnfKfG7qoB6qGp4QgjvVcj18erH
         iMBn/PcZXaF8YOE87xrBA2T5xoIumFq9AOkZs2Qsgm7RQxgMzLnT8Xo5zSBvok7Nv+lu
         nJ6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798895459; x=1799500259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        b=cypIY/DQWToQ9s3LBA+dJ8dclVAAXYCaGnfVVYunQtzZh8OqS3IN6XC9ef71l29zP2
         TAvfaxGpvVOec7E7pJaBOxP8eZQB+TsR87/UNJcFlS96NbfpN32Uy8GSktl/cjouBoKO
         DAB1+jTl19Pc9ZMsmsCcGtjS8EhhSVMwmvevsrHtFVc5GqZfGQbVKFr3kmT3Ilv9aAI+
         mXlOkiqehlmlfgMKpMT6KGX0YeTxZWDrr3EcW5fCA1wowrV3kug/3y79MGenNp2tzM2e
         Wcd4P5NZyu/p++zqhJFRp/4ezLmjWLEmOICgBLh0zn9ZoO0OlyE8xEV8ik3AJOd/g9pZ
         vWlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895459; x=1799500259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=atrcS5jXJ+ZiSsL9hRQvhE5iGS21Bymh73seoznXSwc=;
        b=MGxAK+DvVQKHyABeMM6ik255ABZX5oKH9uqHpy5Fe7tcuMJwhZTyD1hn0Ugtbq3pPK
         B1kb0wkijM75KzBEVa9mYJxUM45xDKhIfIYwga5ezc12dplUczqvrOWwKPWKX2k5/TxV
         r5B6mQOGFNqf/NPWlef9Ze/efQU49BA7GnvTQzDtBA9AaWbRLcWGKZ46L3VFT0Z9ogcY
         abaI33PhSGdsrPBFEhS4O9tpXyqM8e70X4YuBXcVkjSI38u0tUVyJoewIP6puEL1+iEp
         3g3ntMlj7hilTFyYGQA2h7pNrI3cFTEJqes/7EDw+D+f7KSd5n5pU6ugoTAbP/Eo7Ua4
         RRsw==
X-Forwarded-Encrypted: i=1; AL+hErFG7B/WffXm1ZbgZAvlux8tPJgU53jjwRaS8wfaXTbjbIL+kz783usN/3ZRR03hMcGyCnr8/Ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkNDJUvubTJBD5PS0/m37w4b/5nlokqAkOPSY94Akd/uWoqxi3
	gl6/iWn07KP/tlpBm3TSPRaOHRVtDYvW8Y8XofMKhzi9typZTY9QNfj/oiJXea40SfTj5W4GlvF
	0yqcruMiWHhnvflE7UmoImXzaL9oOhFWwRc2lEbYK
X-Gm-Gg: AZFdTZcUYPPagQEOZd+ZqhXkpjjiRakPYMWTEKId5totnL9fFrc4ezz+fUy7Ys1IqmH
	lo+WJvlyFTrSYF4W622kisWHiAehl+A6qAC0k4XIaMl+pLpy1XBtYccz1/3uhksDqau6IUHzs9+
	rm5C4oH4v4M/52np4Pd7jwa/vdwO8HS4DRhPkZ9TuHNyjJdGsW5gwrTDTKPwDz/jdhjmFszIxdf
	iSjKS9CAHLW22f4ruW3X36+iu75MSYTnW8/V+zLkLEy4kD6qoZnfmrDxTFcHARQP7HH3F1vU731
	ASKh/ru4GzEl22WRFMwJpgpavgUxO9rkmXpd9GnKedKoP1tQrDhUVuiFDXXdhM2iNYsNWN75bUP
	mvbjbGSzldS52e3hH2eTxTI0sRaYLXtkrMXzIwY4ZrwYYPNvjFProZAS4n/k1/uwgtCE9vKaizf
	zN2yfzyynCXA3PqJRISo0rZOy8+FgIbAg0qYFNUNOpqdQC1WmDRrQq0N2OdyRg6q3SbQEHVVLbJ
	Y3JdA==
X-Received: by 2002:a05:622a:5a12:b0:52f:9ed4:8d76 with SMTP id
 d75a77b69052e-5608e4e55c2mr139621211cf.14.1798895458483; Sat, 02 Jan 2027
 05:10:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796635693.git.ralf@mandelbit.com> <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com>
 <20270102090313.90460-1-ralf@mandelbit.com>
In-Reply-To: <20270102090313.90460-1-ralf@mandelbit.com>
From: =?UTF-8?Q?Maciej_=C5=BBenczykowski?= <maze@google.com>
Date: Sat, 2 Jan 2027 14:10:45 +0100
X-Gm-Features: Aa3M54p8PRtId7MZFwiGnVnM7HALH0IuCqCH9uAp9Gq5hYh6r4ICxpKbf0x1XhY
Message-ID: <CANP3RGcPf-aUK178MZfbJSZdL-znO8Qqz160jkmUTLKDz=hVdA@mail.gmail.com>
Subject: Re: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6 translation
To: Ralf Lici <ralf@mandelbit.com>
Cc: Cooper Lees <me@cooperlees.com>, XavierHsinyuan@outlook.com, antonio@mandelbit.com, 
	bgalvani@redhat.com, coreteam@netfilter.org, davem@davemloft.net, 
	david@hardeman.nu, dsahern@kernel.org, dxld@darkboxed.org, 
	edumazet@kernel.org, fw@strlen.de, horms@kernel.org, idosch@nvidia.com, 
	ipv6@lists.monostack.org, jool-list@nic.mx, kuba@kernel.org, 
	linux-kernel@vger.kernel.org, lorenzo@google.com, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, pabeni@redhat.com, pablo@netfilter.org, 
	phil@nwl.cc, toke@kernel.org, willemb@google.com, ydahhrk@gmail.com, 
	Goetz Goerisch <goetz@goerisch.eu>
Content-Type: text/plain; charset="UTF-8"

I keep on meaning to look at this, but it doesn't look like I'll ever
actually have the time.

In the meantime I'll ask an important question: what is the plan to
enable this automatically on kernel processing of a received RA with
the appropriate PREF64 option?

I was really hoping we'd have a solution for 464xlat somewhere in the
routing stack so RAs could just correctly configure routing for
ipv4...
