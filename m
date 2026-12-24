Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798102264;
	b=5n1EMzIwkQPmiRaJp7d8yKoJSmgODPepPKAVjZt8JgHF+4KN4W/PpkK757PAGg/RaDAR
	 1ZqnKe6XVHoaExiD7k5ZqDTRZ6D4GnnEfJvJdxv2Pvk+hq044qK6e0N1iHgTIcbkczBnd
	 P0ljGxqpdkLQe24L18MMHL2mONQSFt8iz0SJVCa6Iv75ETiNVLZtg5v2xgmrAWifHP7NT
	 MAffdR9mnb8qmEuUTMMWmVCOcZ5O9DmYYx7a1vg2bkekfSD2H6C0Pjx6jxYrqQGXVrUzo
	 L3/0YzdaEIC0ZeB83ZX7NpW3rlhLA8IEbaj5sMcHk9AUXBd8vHi/jkICRoaAyI8NUTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
	b=H8q5pLjwgay3owaZu4oBei/jjXrxvyalfxSwvYg4ryNmLjKw4A6ofpEMg0+P4cYT4hH1
	 jNFf5QHO9fjFKAICN2ArPc2yiY+RFV3DuWXEahbpwPMPtnp4NZ45DvCqQjm/fCgwxiD/I
	 itdvgy+JtNrFpVnikOdvzUwTGuGVK+TW0FFxjtOCrn0k2OlCubouoVPVbIjScPgxIDXZ5
	 sD2ydvWyZ1OQc1BjYYHaOTsqh9GbBP3qno8MizkFWRQAS//IdAsJYZjsEm0qTH+CNkAYv
	 brWQSssj4DSwlDNDr+yHevsVTj6wWtUTij5NWowHLzU17zkt49qEfKEm918qRUfY8Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F620606A320
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F620606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso434879fac.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 00:51:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798102263; cv=none;
        d=google.com; s=arc-20260327;
        b=VuFQPK9dTPIsWDmRw9rfGn7CLBrm33sO0Q1BgFXuqe5IVppQNq9gOXuvJDpq4oznz4
         BejcH5SV4evjbXIeGMh+NdUT/EjqqUvfE16zPXWlDHg9DZAHiWCeXyCJWZBsPOhvTl1f
         7EJvjpMFK2il0Sy1ji5xh8aqc3f+J5d8GFK2yTRflD0pp11gf0LIOtf2qM1rWQRpuEq9
         Ko+NMlHWgoPrk+MJvjLewtiH8FXQTTWNaEY5ulDj3+UAFHN1CeZOGfXcZU3yqrFLWsQs
         26GwYH4Zc8QjmMPBSYoFucrH9yXxP+lrgXs5aedYaxiFdz5aVLYWV68Z2luwxjXaWxKD
         ehlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        fh=ZHFAVqDOYE34qAjLGodGUfL+fywuCfd4kFKYF/w8Z7c=;
        b=ZAp49aOQQaR5cui9CEmCIEj8NU4LmVnXv5o/KXzwrYG3rbyiZeOZXloeoOffQW/GnA
         SGTwk8GZgxvyoFS1IZTBXv+5op9J+5N5P2hbXzOhNIawtr08btrfCU/vOd+QlaEFO0Ke
         lY2O7zDS6WSHQiJXM/qouqCoVUAqfYitPMgCM251CVZNgv0aKZrs+Zdpc5YDxp2w7Zgg
         0ym/GTCeIGda8LHA9QlTz3YsuCzKmuXiWnBGoJ6rgSRMwMomgvdIOnB5kZaUfFWATaIB
         iNdb+wAV6i8fKiRuQ0qiBNPW7s5+8JdTLm+iITevTFqtB5onEdQL+q0X/5J3virtnv7I
         c6wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798102263; x=1798707063; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=R1e6T1CS4jce9Xs/gH2vq+rX3OIsEduUe8imrFE2uQloDAubUkxVvCJ7dWQ774hWlQ
         sdWs/s5keMjBScqjnRolbaPCcj+onCVZZaqnJTWpT4mir1SFZ+dZcTySNAeQnyAhabXf
         8IFwvpkU92Z/BmSPWMoJOf//7loE6Tr9JCi1extSpn6B7KMtAwfBPgq7iEwetxFcC7Ks
         Mida3/fcWo/54e4z0oaWpl+1OLdAG53NNMYcM1O7T7n6YU27RIj4waPegZ8dpzrcJ2nD
         YctTdJlgiiL9CcyLu/rxVP1dAzgBlfgQZcY7XTB2qh0grSOrMe1PurSQ8Fdujg5GRyta
         nJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102263; x=1798707063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=IhUGur4V/URPSDFRMxF8qDU9v0ZSbdzlLKhKL0FaWYMFYLEaymbk2wsp4mKL+lMhof
         yda0WKIHDas9KwbKKZd0iZjX87QOPvMALBhwGVfSpaZM0R0HlG4MK6pRsPsZrEtvLTvf
         pPCdvHtwRfZBph1X7wFoCEbSTgA/DWrrpVM89tL/2/5MRmXoD5NOLS2omBAzAWTzRqFS
         E227nCzSUN1hNgDr4xBGINTVm7E+bafppivp4QgHEkTMtONuLSFB2r14OK7FM6oWPPRm
         V+5N9g3PBgyGVtUxYNBrcc+Rn7g7/7rQO8Z8fJuAz0NTuOIkgBvUKG7B9CivqrgoSov4
         Rbaw==
X-Forwarded-Encrypted: i=1; AL+hErGSFnN/pGtHD7BfBDZKGTe29uxj0yijnzASA2aUpcqhVextwEf7DYIa124hEOEKHbPCOOa168U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXLFfdrwe/Ke74VrS+8Gcyi1PZWEsyifim6yNImWWAg3oDLGY2
	453sNlVXy8jZMuVuxJUscBFAm1RFIeT6dScEFAzOrDgBedH5dpCrhj7/C02yz8BpHBqFf1WVtN4
	ATGLmpQgq/mpSnS6uQZBjlW7ZveukwUE=
X-Gm-Gg: AZFdTZdt6zaBSPqkCTbAe5XwX92IHvV739Prw9ZBZ/wS9grCtgAz2oes/c36XcSrLhk
	DMXUfPEJTfOCsDvbUFNoFBWb6iKWYUTD08rqo0MSESayZzPosMTQsXv3mo1KNIkY69+YDvdhATK
	hQgIF3DUoF8C4eQ4ES7lWj3uEocP+KF8HFgspjqXZ3FO5XqB1yx06MDLtyon+yGq+32FVRFpAMi
	G39cSAxPW/FcDAJH5lCc7SZKw7eE7bz+B5ZmKKz7rnB7qr+xMGjdz2SdELn3uKGWJiV7O/C3mnJ
	K+wEfyeEIzrR9uT/NCXWpDygTpnsXzyYM+9okGM8IODhxuOwzkFSioUzNl0JyAzEBLVGHhFTtNt
	fLMPdia0NoRchRGlVHGlOOyWiZldUYQ0Ymi1kV5p6BmgREb8cvH/KQGhegbNps0qcLAULIc116F
	Jk9DuQwTXq+NAwH5k4128K9iGaqO1qQ/7QyE6dR8JpOVcGTk9N/03g4bqJqWAztGBGwIi2n7NQm
	PyybHp5+3JF7LSFWntha+0vlvOZISBp/A2KAw==
X-Received: by 2002:a05:6808:5389:b0:4ce:a4fc:a848 with SMTP id
 5614622812f47-5899b58f129mr7140436b6e.6.1798102263131; Thu, 24 Dec 2026
 00:51:03 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218103344.46366-1-dennylin0707@gmail.com> <179759561187.979496.369644725618673963.b4-review@b4>
In-Reply-To: <179759561187.979496.369644725618673963.b4-review@b4>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 24 Dec 2026 00:50:52 -0800
X-Gm-Features: Aa3M54qLwJO_MfYUdU7WqMYBZnFXQcFJlayiQ5Ixotby3R4Vx2T_N5cmTUQiPt4
Message-ID: <CAGEkeHdi8U1Bz0t5+U1To677EK5vdg1WTOF=5M6T7KSgOUKK+w@mail.gmail.com>
Subject: Re: [PATCH v2] fcntl: store the thread group's pid as the file owner
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Alexander Mikhalitsyn <alex@amutable.com>, Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	Amir Goldstein <amir73il@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-fsdevel@vger.kernel.org, 
	linux-serial@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 4:07 AM Pavel Tikhomirov
<ptikhomirov@virtuozzo.com> wrote:
> Should we have a selftest for it?

Yes. I'll send one as a separate patch.

> This has worked since F_SETOWN_EX was added, so failing now can break
> existing users, and the patch is marked for stable. Can we also accept
> thread id here and look up its thread group through f_owner_tgid(), the
> same as in F_SETOWN?

Yes, done in v3.

Thanks,
Hungyu
