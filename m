Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429935;
	b=uYRDjmkesr1F1K6BoMHNZns+g2gSCwJ+l72gYX8AJD9XrGqO7vD6dJLqihb78c0iFaLz
	 OiYPHLEhoHVFDDCzMr3z/Wg0VLM92nYpMXT1Zm9MEt4a69iwOkR08E+RxsLh5GOJ1giom
	 wSWMien76e0n64HIa6U8QfLKneyAjeJ8+UJ4w+TPAyT4mSYO9sF+eTDfNjAwuxxYMXU4t
	 pJ+vSYNWi24wd5DGnT+V/KT/7M4pcwEjDN0cJykDFcNslA6Cfa952dLVQZosvvztU98xu
	 r59gEjoghgJKzibdiOU0tJ9TcpIbFdll5G/Dh4k+lqG6tHWDH6NzDyzUyPzl2qY0LgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XZ8QSxmJ47fSdnswdCp6r9+42hmkZ7i4YwEfZrnPrO4=;
	b=NI2F9huJsj26yGtxbdynOiJZTDuvwdr/UX8NHGzVlEifH2hONKsTCunJixPAAMSvKUNQ
	 e0z/uGcChw0OsaBJC59TggiuqMplbtIWI5qZsWYioEkkRlE3woEPS3g7eHYc7Yw64AuTR
	 t/BUGMqo6YE/MfkO8aaOjvWMdoqRZT/nIU+YQH3rZBpZ8BhUHss5DceXmg1mpPJvDpHm1
	 BBRe1FEeyi2IMZeiIfB8cFWsXB2Rm85QYb4unkyhXcraU8naFG+W1wbVnPxuwRIjhwMzf
	 H2peSLyXQA+PXykxP3LyWTrlZ3TUPo69i18yRFwD67cp/fb6Q13foZn/8pkWnibrTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdXNFLQT;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40340606A6A1
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40340606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdXNFLQT
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso498560eec.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429934; x=1798034734; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XZ8QSxmJ47fSdnswdCp6r9+42hmkZ7i4YwEfZrnPrO4=;
        b=tdXNFLQTfrfN8hwP81dATf29Wxs91qR8ekieXt0Tx4yjfg9m30P5XtvF70anhUqs95
         cX1IJIbr/l7/WbYRBUD7zvgngyHKcDVSk82e0R+UyhQUZJHfMNRjku//yxWjmZMxFzgq
         bdRtf/CcOlv9Rt+iz304PxPTV9YTlDWVyKPpHtyg0sZksZt/E4dOR/1/yIi+qBahzUYn
         GeO5k3gdAZBE0O9JbipFj0pIbKobb34iMrs18c2J9IAVexudLguuqMyPDpSG47rqGcnj
         UnnThkkrrN9FAJlZ1h5CgZbVZJHUZuyk4GVWSpz9RmLKyiuPMqzJE9mQd0cfm06MYJOa
         8gaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429934; x=1798034734;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZ8QSxmJ47fSdnswdCp6r9+42hmkZ7i4YwEfZrnPrO4=;
        b=DnUFTJ8Dx1SqQrth/AJH3ONNutkxfSfsCliGgtIU8VGGqi6V7nFA+JfJvsosDe4EU2
         do02TD9MjzchQ+qjZNnj4by08nXGWYhe8QE7udHORDWVKh+hDJaP4xrxqXyQFloO7Qjd
         nMqcHijBt7bUwBFwCj6Q3ZEsSuLpCSEegbF7wpoKVLI+4ERBov+4soTcOyPEdOlwIkFa
         CDGWRryq/X9bL7IpBwfQ0Vmn2gOZea35LcaLVqgM5dmeI85NtCcWLKvGoJhrlQmoJCAH
         B6h1BT32B1dGylSLwNAKuYzV5RJ8PghFjFGvmUV2BbzQu7frjdC1Lgu5r4cARJZoEUhP
         L3dA==
X-Gm-Message-State: AB4q+uHcndh89bk3N7c/hxkN4CocCuTbyDvVbDRnqzchB+Fsn5Akd82p
	1vdEgXlDDh1psRt+CiXtg0q0dBZUt163MGObkVpoVAezOCiwtvMmlBVx
X-Gm-Gg: AZFdTZfQJErOHdnXWvY8BmKOxcgHCPS1hrfTkpNGu8rkV2ASsUSqfDm2Z9MRT28HGBv
	TRUhPzcNc3s1bmL/0SzGiuXrLPjp3vigwteQMbdAT66nii6Z+e0S0g/U0BzZpRDonpCBwG4kRI5
	mBGiE3N/Gppiir3vFpdvN4jPKi6geiPhbkGEE1SNssdmTg5FMQEWhKLkTwr02tUxcwZ6kfYB3cO
	0S+Qo45N57AlM8KD2R46vCvSz5Prd2FiTS/L8SvRvx+dnDBVqVk2gL4pYFToMF97S6IQI/b7kjK
	a2r35p67WG3mklv0mVXSaCmqgLFXgKLg+tFcqVPJH5EaVvcc7cqDAtYvc4NySoUXQ4gbpXBNtoV
	PSjqdDlv2EuCtiy83oD2Urkdh0ZpfwDyoSICsuuxuOGAwLbeEZjjPQ/XqVoVrltwTtD1Cocp9AY
	aFHNWyFwm9sP+zV6cJoPBb1Y67CM8LQuFTNSNeJA5b2ggs+vQ2FlOqnceadUTg8DUls6yETQwVR
	y0HAmg09PSj2M4uwjZo2dp+uCPdhEorQl0L4z4xo6ISw0nygcCMjxX0f8DwywnOXZm+rlaOg2y/
	BbONaMk5rntjO60QwLURe7Y6305SGig+hf+6/g7kc2gLCI8Z3+sw
X-Received: by 2002:a05:7023:c9da:10b0:1b5:877b:4894 with SMTP id a92af1059eb24-1b8eca8e842mr2153356c88.14.1797429933928;
        Wed, 16 Dec 2026 06:05:33 -0800 (PST)
Received: from [192.168.231.1] ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm11275240c88.11.2026.12.16.06.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:33 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Kuniyuki Iwashima <kuniyu@google.com>, Hangbin Liu <hangbin.liu@linux.dev>,
 ipsec@lists.linux.dev
Subject:
 Re: [PATCH net v3 0/5] net: close dst device lifetime gaps during unregister
Date: Wed, 16 Dec 2026 22:05:27 +0800
Message-ID: <179742992742.39672.15088390370750462673@gmail.com>
In-Reply-To: <179742910287.3294.10235103987296423758@kernel.org>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
 <179742910287.3294.10235103987296423758@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

The IPv4 and IPv6 confirm_neigh races (patches 2 and 3) were found by an
AI-assisted source audit.  Delay-assisted KASAN runs on the exact v7.4-rc3
commit reproduced both bugs with these reports:

  BUG: KASAN: slab-use-after-free in ipv4_confirm_neigh+0xcc8/0xce0
  BUG: KASAN: slab-use-after-free in ip6_confirm_neigh+0x6a7/0xbd0

The delay was debug-only window amplification and is not part of this
series.

The XFRM no-policy race (patch 5) was identified during follow-up review.
On a v7.4-rc2 net-next KASAN kernel, a reproducer which repeatedly deleted
and recreated a dummy interface triggered a KASAN use-after-free in
xfrm_lookup_with_ifid() in 3 of 3 runs.

The late teardown grace-period placement (patch 1) and the IPv6 neighbour
lookup gap (patch 4) came from review/source inspection.  Those two windows
have not been triggered independently at runtime.

For v3, the complete five-patch series also passed a targeted QEMU stress
test with 100 iterations each of the IPv4 neighbour, IPv6 neighbour, XFRM
no-policy, and device-unregister churn paths, with no BUG, WARNING, KASAN,
Oops, panic, use-after-free, or RCU-stall signature.  That clean stress run
is validation of the fixed series, not proof that patches 1 and 4 were
independently reproduced.

Regards,
Zhou Qiuyue
