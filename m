Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665246;
	b=QRpD8DWwXso4nCPsPDwBthswOHdcz3qY1R+vuP5ix/yGcw5xyM57f/TEDTUatI/iHMg6
	 qA7+TSM3LYWl1VYQP0hShAjUm9thHffvH03PpNAgF8A4t8FoDoVcZv6Bhpka3LYs6+7q6
	 FnoQvSZV2Ad/EuQa+4HcUd/6BbXLvJR/yHVrOfbUNSQsr/O1OO2A305PG6tgIdH6Xjw7V
	 tuo1RV1lfWazwvoGa0Y3Zf1kly+E0MCVmZ0rbl8VZGQpmbUN0QDr2QnSlqW4bH/0LeWkn
	 CG6VI9mPJPLcf9Grd+c7oaQQ1ZhNsOzqSI4jR6APd4vwrP7B8y6JEv7OpLD99MHHf1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
	b=LZrZGMUkq9il+ZrAv7+9OQcXHXlLsvSeB1dIUB4m3Kwg55JOMuXQyWAotU2+Sf5SMuc0
	 UUNLRSKeBH7hTrKILqZnCoemxVJpay5JnZMlb92MHPlolCHDaZHPCNauX7m61uBkYAKqN
	 d4rcf8l6SUCCeu3KQoo+mp4Wrkr6e1H7Ec1Icikbz/DTNPZ5EluH6yMFPecLpPEkaEgGu
	 MNvyAEgQbYc5BqGsFOycVuYSGuH3yU1TCdlANyFKv8t8ymEjjIQtBxaYkxiaT5CgcoBth
	 SkiRxY9LSH1Wm6dkP/bZDRyucIl3m0BLK3B8eVS//z6wUB0bNmNaULRkw5eoqZM+EVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eb3mbZOf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EEB606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 21:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EEB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eb3mbZOf
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so6653206a12.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 13:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798665245; cv=none;
        d=google.com; s=arc-20260327;
        b=OLOktOafLxul2/4veswOdoGXjnUr5I/0UI9uqTTcIFZUCz9isM8x2mkmeEpwraOW4+
         xYAha6WgxgTizP/03oPX2+wkcsOTUcQVMUGbxMBLGGWuHcbdlWzz4GR7lpkqTnYKBnvf
         a6lMSvinqbHB3xDvCFKYoBU6BUQWz8h1lwOiTnZflijAs7usSBpIyST127KUEIsnvHi0
         HC7AuSl1ISu0hdRuF4EOfQGeC1q75bm46tuEQpzeV/DNLrQ9DlCoLtq2rs8PIQXa/GKg
         IC5i5OF24+b37Qz13tFiwspvsi2235JLbj5LUd30tpR4DBuD6x3iISM/XjnUQpBkdTrh
         negg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        fh=YRajJMvQtgTCaRprZGdaf2c69fNWRPKEyK3XFGzHf0c=;
        b=QghfeR3iy3i1QIpRF/Iz2jshYMYk7TryrA3U8Mrfp6XzEfM66eWxyq1mse53aw3hBM
         gR8AXwO03bewLPKKElxyesBJFtnDyeXxk8rcJOB5SgEXTgFXIC9mvjKJk7AhwqrDV60a
         uY/hfefll4Zk2bXvKg7VRY/q1QBdmI+4y0ka0xXQ9Gynm6sscw4ZeQkdPLvp3lMSTInz
         KcevYSm4hKsvx0rtCo9+fVh/r4+X8azpgPJcvewAF9Bm1VhQWnX9jysQNeQEuFR3eW/s
         WvsjWHJCvUIj/YAoAzJSDKciaINMdkVyQbrSYjd1zZF13Aaobf/orenLstE81x0XHm/b
         OEkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798665245; x=1799270045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        b=eb3mbZOfdMMSUk0SNgK9JQdh0ybeqDOCiMFnilgrIDjtZ15nW+iQAF0w9Nejx/K39v
         /cjxf3GQ2yU9T5CrIbJZjPFZqI4NtoXaLzwoqSoIOLuVZyzq74zCedGStYBt8pv26MYo
         v+WKpv20mdrwYwWy5ecbwAD+erMFPseW6vNSQRidFV3o/7O0CmpX0IHjKZDhaCNx11li
         JzPGhUqZDPAE3c45UUASRzfSERAE1YoEKsOehHqreQx2Q2fp50aX7DvfSMAdiUenrVRT
         6Sk1UCQW37iHJfF+j+971prJXFweImFokLDxktAQlvmYpCK3hoacS1oW0THhItyx3fHZ
         dPKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665245; x=1799270045;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HAl/yhTNFEZaFqZnKU6J2vRlohrealJ1lFUDhXnDa0A=;
        b=BxY8YsApmmg4wc/Zl1+s1NrG9Eh9uzswG+zykQUKW1LNehas+JPh64MgEtH7fI8oCK
         SoCIXRQtPvXQo187Hu3kdJ0YZHGj6Zk83bzFEFA/Fa9AIK2KzL2FHSnoviEG5QTgmhli
         GhDv8qFyQ3F/RFZZfmUiTp/JU8XnjKLx0Y0Iu2BTzwUqAr/38YIXC6PCnj/FU/ckYzle
         mtvXJSzDsc/I1kCp//BcjpLNyHnoy8O00dcGk72u5LXmLls4yawA9PX9zdkLWF6ElPo3
         qUyNUz1NUJLIy+HIW1S23IOqUgjOJE+L7JrJcGExjEgWaZhqE+wF4v4pT0HeC0b5Zuty
         ZFUw==
X-Forwarded-Encrypted: i=1; AL+hErHbC+CuK4uV6jyAjXL3ovOgFgsn+MGN0lK9Ebw8sEgn6sEtOVyQrTdww1DG6o4UcKV241vWIRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKJgjqn2zXkriZDs5pBB906RWqyk0MUUocWaSg82U6o/nLX/Fe
	FUEC6t3y1k2yRr0i7a0zXMGOF3FgBzUH4lgadqAAjWssudQI0hJMa7ofztxFj9y/EirHbNNW+Nf
	sTlxgPBvMyBpKLrjjthgbEAdz7E9C96Bw+/gybHgn
X-Gm-Gg: AZFdTZdqQP6PTid8lOVZztj0dOIlGq5XvxVuau6J8GHFN5C4ha4t9t895WWjzp1/I9A
	qC2CXphN9VWAMBD195XZx54/HgOM9uPh2LhNK8T22Xm/phz/FQZAY/4Jj8wJr0qblmcJ2GqHI0/
	TLoVTgindJZ4UMvf/pV0oUzFKKyFQtd068FVOj5dl4YySBFaPzd0vfXimyImjdaOisvOGENUoYC
	ZteA2cgLxcKm0cfo55KrmLBxH1VBpDzBSMNFHxmei5vnOHySMdog2wZZaadnhxUGMzb6dXReDBh
	IAR7P8lgBjvmOiZnmPo7z/GgnR0nXJ4NzO+9Yg2nEFaZBfS5VUi/n+oaL901MWl6xw2VB0GZpZO
	IljGtwkJ8FhFbcNOhW8dgFRw+9mcKdAapcEVxAqkNZ9pDP89efYA/RzcGLct241kRksCarKCSlH
	72NZ07g8DKPt9k++vWPST7KlfakeGK+xThVFt+kJGRXHjlMxCw
X-Received: by 2002:a05:6a21:8b07:b0:414:98ed:1100 with SMTP id
 adf61e73a8af0-430e02b1723mr25686511637.57.1798665244900; Wed, 30 Dec 2026
 13:14:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218071846.497170-1-xmei5@asu.edu> <20261228181028.072744b5@kernel.org>
In-Reply-To: <20261228181028.072744b5@kernel.org>
From: Xiang Mei <xmei5@asu.edu>
Date: Wed, 30 Dec 2026 14:13:53 -0700
X-Gm-Features: Aa3M54rH1Wqdq1HTLlOU_VRYXOscmYwBlXamQsx9vwngaRaUzC7AIXrN_apdjBs
Message-ID: <CAPpSM+TbbvC1Ar6y=9vMcQAqR+WDo5sp4M0feqPwkm=6O2uJGA@mail.gmail.com>
Subject: Re: [PATCH net] net: core: reject out-of-range mac_len in skb_mpls_push()
To: Jakub Kicinski <kuba@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+0c01f3aae4ccc28c@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:10=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Fri, 18 Dec 2026 00:18:46 -0700 Xiang Mei wrote:
> > Kyle Zeng's "net: preserve skb header offsets during headroom changes" =
[1]
> > fixes the same offset wrap, but only where an existing skb head is grow=
n;
> > skb_mpls_push() is untouched.  Here the headroom is reserved when the s=
kb
> > is first allocated, so those checks never run: with [1] applied and thi=
s
> > patch absent, the reproducer still hits the same out-of-bounds.  The tw=
o
> > are independent.
>
> IIUC we're working thru the headroom reservations and clamping them,
> so this fix is not needed. Please repost with a better explanation
> if I'm wrong.

You're right, it's not needed.

I retested with a9187d012cab ("netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM
in netlink policy") applied and my guard absent. That patch works.

Dropping this one. Thanks for the review.

Thanks,
Xiang


> --
> pw-bot: nap
