Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797651541;
	b=vA1KEiMP9nhZNVGapD1mv8ODRLXQMFCf0SuJGxe/dQEOBflPsRGfDHyX1/GVu/Jr1yyW
	 TYGhLzYcaG8NBAtpn1SseiMXb9z2d9x9xIEHp1lQbmgcmuvD1FZHwI15QeTn7u2wXnhXJ
	 xIwuZo3JeJ3NJMfnzKQBRzEsO9dVptXf7ZC9nZ4YGyUyoVCG6Y4cLqGtrvh3mAkrJClYZ
	 sHjRLT7ZK5jSySnvK0JRkaYfZ7s7jY3/ySgeRg99nhvgHw2AVUhDyMAkonXzhOY3urpNX
	 IYXCYUtDyumUkg91gYIVzpYhJPfRyd00VGOBZtG5JyTWyQ2Uy2ojnDZ8p8p+LvdQuKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
	b=vtagSSfyRiMPoW7MyjVEviVBWlseSDxiUGwm9rTJ25ZAROuDnXW/lTBXaikGseB5ilUQ
	 6crvpW7LyilDEe6ehbrawY6DQoPry07eI/N/ZpxSg6N6b1KCN0rAJOi+sTGRXh4gS1lqB
	 8XB1FECiqilsNXzNfsSOHYz5aN84pvr9y1uLBXyy0fIwDsaI7AX9NLdf6Lds913+yBgJe
	 ERnkGs9XWxohuKejmlJRvzLmWwOgQthU/wzlJ++ZsCZ0uMtns5Np0qTjf0FupfVzKx7Ms
	 AlL2ZhXv+T4YyR4WnPZcfJDL+fhcv8uQNMqD2Cn5QlVWnOnOE44egyxPygmFQgq4Wtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMNilarn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2C1606A32D
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMNilarn
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71c590bc244so1570078eaf.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:39:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797651540; cv=none;
        d=google.com; s=arc-20260327;
        b=jrR5KSI83KFM/wrTw5IGgjiQO0lXEXGK4RdM4OY0VIYw7Lwk5QDv0A5udDO8KVQkDE
         XApOScCoJ+bI6iu0R+wbRXWX1NuvBiWkeLtLcbPGQuziiNNajpYskDjcuoa5wWzMOvW1
         iCthxBqF+NgSvDaLgoiFWp6ovOLXxnZMmO9bwqLaMkzwhnyu008QpyysEtCbIbKV6cye
         vn+CQ4iudoeFCUMdbEAasS/0hvHmLXQFboDZ57gd8yhw70ukZkbDcmNwUvOsTN5MrYrP
         NPLGTz8HiJ5JrUNeLzVYm4y2LBATEQQZqxZJHs4WlF1IRmKArMb5bCeSVfPWj6YsbayR
         M08w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        fh=O97lXRYPE9u4Xq3Mx51A9aQ0g2puP/yoFhkRwHgihCc=;
        b=XHrQ+E0Kmg6gnOfCxS5TL+XILCAgOgaHmdLc134AKCIMGW4EHD758/X7IGuRWzaygt
         bL40qN+y1kXImhG/uUOExcqJ0Av1elNRWt1dsRAWohRmUmOCVL6plE1rWJk3EEDiTqoL
         +sKTj0Z+kkliCQUYJi6FIm8zgIoaIIv2AjFc+7qTWfdmwGYRmd5d/c0lnbTAnRRfus6g
         nueWCiKEX1OG6jNLWxGfR4hfYy97bKwDMJE43EPJyJ3ZNEcTfb+fedTfUl4edD0EGTVh
         k1fb3KYmMKtyCUS/GBoqlXBO5QrUXTqd6fYUcG/u77zti//QTa1lN4o37cTXVjR/cZiy
         o3Fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651540; x=1798256340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        b=JMNilarnyLRDXNeRLEFP4ivrPrp/mFODdSWYYJGQzRKAaUr0yzgM6ASSa3gOJbZ8HK
         Zi2REWEKrnP8QZkLBQciJYTbL6p8vaAyvgNY6OBBMxyZuOfD+7tVXUwV0kyNhwZAo+5e
         mO1smxhlNAUJMyuMQKqzulRPvzJxUkB3xZy6mInrme6MFrHKAN9pzI40afjDrFrue4F3
         BN60XY+dD505uMu6pzr5Lr+BiXb54a0GTGOFrSfM0Mg9OCQuVSp1G4fSKcemTV2Uy7TM
         vjo9qeImjMNHe2d7X65/cG8lS9tKEosEeacuzF4JMZ4Rq7UxDnJ3EB0JjSxYY8pkjf1G
         9BvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651540; x=1798256340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IafUVInd0RnQDFfz9zO9/JNRfSoO1/WjXRGUL61Q0rU=;
        b=rZERHsphS5gK3ZVdKzTEGr04YMmwDEPte6GExYUDfGkFU73ppM56bqqVFhDEz/s2yZ
         a1emrI3gPpvB76cXynPTHgZC/noPODKaTWxjFctFVJ/bkO3x9ZbfPB6xHLtiU6PtlTYf
         LABGXDrEKFtUBgo24TTBBWy/6GvrvVKJE8/+g2Zemu2sTiGWHrxz8qiTl2BAujCA1S7h
         1DY1pq8Rf4378bMMY4Djy9a+n59GkTEh7bPWlsMBkFsGCNBb6h3dqKv395ETNPuTCIqB
         VBIvKfACIFqQ1uJ3Ic4JDsqRVVqrabJxcYX3X9XtoRpinwnbs6dGQw1wcuujoWZUbDSx
         UF9A==
X-Forwarded-Encrypted: i=1; AL+hErGbSP7eapDCqEmYIT7qWkKUTYzGitV1q3/yLX+ltTNY5d/Q8quELJBRo21j584qGrA/gYhHJV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0lVESO63Guwg+bzqy5n5s8mGKCWOLauD3mxAKhbsdmW7XXths
	jbOiDCvKVY4oxyCJqz27hFsbYRjRT8k7A+lWy/Tg29hs4AauHfDKqyePE74IFY1XXwfUBUleVMW
	nodIdeTGuPFLXwzTGZ7qBK4Arla4fgh0=
X-Gm-Gg: AZFdTZeyRiyiMT+MXxleOQ+9BSV3qzKh/0JUoOVA84y1hieBRW8xvY4TBHk1JpssOFh
	R1IAWE72cr60B+6+EpPh1BY8IUi7rO4MuEdAKwgQkPInl3NG8uvBE8dXbv6gIteD+Ga+J3gP73m
	Y7+RkoyOFNiC1VYtVIyXTkQWym+Ku4mcAQOVZ+jyTbLzl8dSt84pJWBkTDXHyIkg4Ur8KA8T8vd
	gayoTcNGzMYDlRTsTKxAQmikeYP2m96wzp029Y8bTXv/YSXjLD1yl2c4PvGGkLD2u3wm1aMF06u
	iypap3eo3KfDWVxqgHeAZqNo9Hy/11PuffV8tjp3DO6FYRl2SVBrxGxIy7PFfiupKb89526AL5a
	Ouhyo8PYyYH4X2SwleXoB1YLmVt38HtkzLjb0us3svpYCgt+Z4jtB9ESRaT4UAhCu2RVdAp/cKY
	ckcf4Ybpb9WC11C5LflpmFxHuqQFCmK9gE6kO3h0aTPoaIUW7vBqNUDzzJRT1xxaVOyFg8CHjT
X-Received: by 2002:a05:6820:1395:b0:71a:f390:ae50 with SMTP id
 006d021491bc7-72ecd8aed91mr256482eaf.84.1797651539949; Fri, 18 Dec 2026
 19:38:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218094821.965419-1-bjorn@kernel.org>
In-Reply-To: <20261218094821.965419-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 19 Dec 2026 11:38:22 +0800
X-Gm-Features: Aa3M54ptYFyhDgOqbiGYh0cF1D9EqBP3fQ1njilowjezmgT6LPhloHfL4IThmzg
Message-ID: <CAL+tcoAyfMAmCjQOO88FQuYXFuAuxrjj2foBe9dODp=h80hbag@mail.gmail.com>
Subject: Re: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, 
	Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Stanislav Fomichev <sdf@fomichev.me>, Dragos Tatulea <dtatulea@nvidia.com>, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:48=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:
>
> mlx5e_xmit_xdp_buff() calls virt_to_page(xdp->data) before it checks
> the memory type. On an AF_XDP zero-copy queue, xdp->data points into
> the UMEM vmap(), where virt_to_page() is invalid. The XSK path never
> uses the page, but with CONFIG_DEBUG_VIRTUAL=3Dy on x86-64, the
> translation alone hits the VIRTUAL_BUG_ON() in __phys_addr(). Any XDP
> program that returns XDP_TX on a zero-copy queue triggers it in NAPI
> context.
>
> Sashiko, an AI code review agent, found this while reviewing a similar
> AF_XDP fix. The AF_XDP selftests have no XDP_TX case, so netdev CI
> does not hit it.
>
> Look up the page only on the page_pool path, its only user.
>
> Fixes: bfc63c979690 ("net/mlx5e: Remove redundant page argument in mlx5e_=
xmit_xdp_buff()")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
> Sashiko report:
> https://lore.kernel.org/netdev/179754629455.3147.9179560257079764002@kern=
el.org/

Thanks for the fix.

It would be better to put the above link in the commit message with
"Closes: ". No need to respin for this, I think.

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
