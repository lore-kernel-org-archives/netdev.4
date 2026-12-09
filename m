Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796831577;
	b=w5/m320Q6vXM/QIbwToMuCGHbC1W76U2ExioaMDqtwdwVWlKB0VG7CZB9RFhL7n1Udq1
	 vi5Wc83Na0zr3YJnEoN8KLwwH3Fn+WVlG9PNASGNK1O+x0BisXgjHM4XbpcY0YqwCfJnt
	 Y+P+Sg2rhXxcPR9vKzKA8jSi4tqqFggGrwXCoA97/Wpg8S+Ozpdcif9GXHsFlquB+dyl6
	 Ag89mnNXrIn33SotcOWfwDosZzHOHHq3F3x/IrYnLgbWqgj40THKfPDFxd/TRAFg4WKhI
	 LKViXLJC8vRmaP03zdefOOppfmzgKCtNmnZ3QNE+6kyvW2FxBn+tK1LxnMfUTM63sFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
	b=p+4y86Qs7RyKEtRe536jh1EsZROiLl74OC1JKBWyC2GTcebkTMOkQdLe+XJ+MuoBCvIZ
	 gubMgI6r8kjQZMpAazk5QvmSWPqP3gDdDh69I2svcH8G3OO3Kr1SYiS6Bjo4vrM8+3928
	 I+uG5j7EXQXjn5w/J3BMerVy0sWVbXOz3FzVq52hQBAiEETQmnyTHhIOoa68sZMzBoykW
	 BK67WDhseMKvK1Vg8BNoj+XtutvuKByLqrvux3ZKE1ZRYc6ngZ2LUFt2B9GjTXhxkA07G
	 h+BTBG3upadAB/T4iJTiZLS56zrYh+6Zl5GorUJPiHqlVOSIFGtkF8yNzIicOizIcrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89508606A687
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89508606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=gLzhjMd3
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b502b9b702so13551777b3.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796831575; cv=none;
        d=google.com; s=arc-20260327;
        b=i3/vMy1dqm/IqvEOY2KGwqzTWz6Ekqq6OfrT0oB3l2/hpswOp7KiUdhNrCpC7LZJRt
         eIcVBGtsLIrRCCR93UAMy9xLfJcHiVo/9mnNPAzT7G1w62WN8ipwdl3vGzYbMxtChJZL
         8cL/U6W7YAP9PgdYuKbBjGYIo+Nt6dK0+y5Y7gYJgz4Dj3KAaovYY/ec/WdI2nbYEwnT
         uiTo3pEOASgcLxiAkTSqC8SGzZEGLfS/cT8hihd11vpmLiVriMSgXPw0h9iBAq3GwFW/
         Y0uvEp/IWPo0R9Av09ZV8z5zV/iaYTbugEqjATxpFbmBgefSFclTPQq/LSOUYo3fcTq+
         sD2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        fh=GwratyJlXsy0vP6dDWdCOc3ZE0ml64Ipu77yTENq2ZQ=;
        b=L7NEwdj2Aye9wf492unnTo5qEl8LQyMaEIFDKOaOGZIYEZ8mw1xvHTeAZZdjFiHGNz
         9b0gHgwxuE/pSFt1+u04Jmtci0Yua25SOc4QlnqAJu8yu0cTPUMoZaE4mQE2/RU6m6qB
         SgLkuzNYD9IJD2GE2BNjNeJoW33SUbdDPdB1NjcmTEywp3MUdrOtLModyBPlgnJfSHV1
         3IORa8Oa+m3+hpGHP82Bf1Bkl3eKIscd7dck4PzEoCU/tUF38OR3cGFAaKYhwCN/ZRkX
         rcVjRkYVlZLXOzjxa6QfKIW74EZiZA9+Ge3IFHct1VEoxD+fLN6NTQlXS5DrVEtoafjE
         s1GQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1796831575; x=1797436375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=gLzhjMd3aGyRURG//8WCLjl12Ymw6aRqZrWpf7zTh3F9EOo8tPKyN2j/fWAq8v72zS
         BPdv2T7VHUrA5jpVroh31RsBSVntGvrxLrhigVGo61oD9zOLEvhWwyE47stOQ+Vx2Z+T
         Nvbc3iu1NHim5SHLWkHwxWg/MLvgaqLxECM3R7nz5ttJT298oCj9SWfIjXA+5ocFB4yr
         /CvwlR1s4R8RbI9X/+ga1ueO8g/3uoaBQd0dmtC6bPCZBX2hAixrWp1+0nHHcu4ioWix
         qyby1WhOcpbVuump3k2WTj6xdgziz8/n4HSjOkRPUu67cv6NGKH3t3KEu6gyJCWtr7mg
         w3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831575; x=1797436375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BLSK4QoAo0wpVXKer58gvZkv17k+HyXeTivr86pOag=;
        b=vIKNiDv70pZVJ+ith67IY9fDgxlHeMBA7jQkSBMZrBniVSAUYCWATXp5waqoGw+ykE
         avuA0/YWIbc8oSQ6yZKwp6hXcjEeYCh8Ju71K2trG0RzV1g3hD680iwR1YUOqBM8AwwH
         +ozbg5KR4oH4mVgsdtsheaWZGf0AUnqE9/34RM1Ov+T9Os5eB9feYDUUz8cVcImhqDTM
         +Fpc4C/KfaWl6x24ECJziwWkdVck/W/tJxLw0rV2eIx2eZkyJyZsyU0ZeiG8MxqqRZCh
         DGYSZuiyOWElxEKAT3iGr2UpulBq3uIkVJbJHqDcrbTWwuVEUfVpyHIrSatg8p1lZvJN
         mZmw==
X-Forwarded-Encrypted: i=1; AL+hErEbokIz7e7vaOBM/ymd+cVXrEam4NBoF9O2FaqH5ZG8pPIr/MojW7Iuy2R1GC7nN6of0HD4a74=@vger.kernel.org
X-Gm-Message-State: APuU4Z9quZ0CSccyQjIpWkQYoOGhuNSYUpEdrBDkEV3knSIeKXdZWdNP
	zRiqdvcQ51BvULyHT+4LnOnPumS9xG44k5+xXU65E78kzvUGmf3TqHSPorVmPfxP/X0qO2zKXDj
	6HmoAlFrrY7P3IV6tbkV0y8d3p8ddB8uWESaK6J2iVg==
X-Gm-Gg: AZFdTZcQpBvckZ2vNled3TfFnBzyPFuVtS18wtp6Uj3f4D3nG5AgCjeUqyrNURWUICD
	WskBNgJEgtq5DyuKWHFOkf2+ahjdO94ch/OMZYuMIhnNG6QlXadl8u0e+wjS9/5WXSTxGkt+zw9
	Y4c66wNlJ3+4g8sxfGpmPtVBQWX1iDw4xto5lBnAko7CFnKtHY6Czp5WH1BtZxTnhq1PAkxxJGo
	WQMZWEAqWK7tmE1h8OEPTPxFj+bn6Nqd3TxbrzrfaBjPJ/UqZyuVjH9oFBS+ep8TYfvEnQWZSNW
	t79dPbynV65jHJYHSB7N9ucPEBDuGKfekLI6aig2shNZZUg8t4l6b+aAJGNvuH8lGQJddyQARpk
	QSUOKGczDzG7IZe0cpkRXL3d8Qqfk344e89fzilxY+C/PVokVRpkr/03qnW3rsXQPkHhp
X-Received: by 2002:a05:690e:12c8:b0:67d:ab75:a917 with SMTP id
 956f58d0204a3-6802dab32d8mr1048468d50.60.1796831575436; Wed, 09 Dec 2026
 07:52:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai> <axjS0mZGabl_AzvD@google.com>
In-Reply-To: <axjS0mZGabl_AzvD@google.com>
From: Kalash Nainwal <kalash@nexthop.ai>
Date: Wed, 9 Dec 2026 08:52:44 -0700
X-Gm-Features: Aa3M54pXRP3ME6-u0qkaoUag0FNZ6e-cG_VuHC2eYDR7L6IgyM-mf_If5JaGvEE
Message-ID: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > compute_score() scores a listener bound to a device higher than an
> > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() return
> > the SO_REUSEPORT pick of the first socket that beats the current best
>
> This has been raised multiple times, and I have local
> patches to address this and related issues more cleanly,
> so let me post that.
>

Thanks Kuniyuki, I am fine with that. Could you please add me to your
patch threads so that I can locally test your patches in our local environm=
ent?

Regards,
-Kalash
