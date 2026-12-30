Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654160;
	b=4nccM8ReGGyNEOm1k2ov7z2s9l5QCWa/ZoiU25uvus8mYMJEYXNxssSmaSWxb6mCDHv5
	 j5I+YDECfOH4o0hMYKx+ojq+GHXK31sGa6b9OAVDzjR/p9UzJIWhNu8JdpBMLoeOHwkGk
	 PhyTcmrZRYmJN+aMF3ECDtBEOZfjULGXT4d6XTEJV6eFm4hlZiFNuxa6svSqV80IYcbjK
	 Ksf92KpO6IVuCMFWf3mkpDlENZjnQtRvme2nc+AaMdCDG+BH+qSMzp2XzgB7kTdpw7F1o
	 qEpSBI5uo0FxqaprVN06etYRkZV/Ijqw7Fz3Y0mBxwmsc60IeA2JaezPd6fNXfn5xeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
	b=fjWdLOuH7Qk9CXRyTQXyYAxFftOMW9wpl+5dGH46duzTjWhs7qB/9GIDJ9Z2clB7fkJ0
	 /T5XyOb34abeVwUSpygq02si7+7KXUCePp608BYuGC3ZztN0SJHKSGvBiRnG/KeVBW3ZU
	 udWuGzPAHlJe7ppZulI97IfIAgEbfiJUalIpJXAcXMBhgnTS4EyQhAQDp09snm6AoNU7o
	 mE54xp/rMioWPX5fRArzt3hVix/1I4mEWBpFwr64bLkG8MSuzUjLWLpVmUJQ/Mbi+6OW5
	 SGL+3m0LAakGQ4WisrhHWEZIPbHsuu4XfmoIejsqI2aOi7vnKZxwgr+1ZN84b/pGZqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BuXyTq7n;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A708C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A708C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BuXyTq7n
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55e785b41fso1147648366b.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798654158; x=1799258958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=BuXyTq7nLwljwY0Pk6PEwj9p/JCKcApn/rE+V7c/vcFiLn9/3GsI1NDTwzwh7H+J9s
         Vy1hGUs1bK+TgQuCzSYj9LfTUg+SnEq7TgH6itFuI1n1cLh01AopaPUWwuN3lxukwexn
         2/jeN7BewdjjL0MdWx7zyZsZJxmdiIlIW1nw0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654158; x=1799258958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=NN2TBHjYmlEt82oKs7XCshol6pXRYVT6pqpBZpx+bHO/qCe4Eu5Q7VFmF7RlD1bpaN
         kL7TRB78KITNJJ7adPG7wOE3hFceQo2SK44AsdmaA1+St4euTXxpZCOwTh9cjys2VTZM
         Jvobo5Pa25IPzeOjbBNk3AgAjR2fbvmwi4z6oyQMfh/HeUV0IPsFWi1n5CYa0/u4+jr9
         Yn5fjwcuIbKLjO3yoWCzRgQVFQU3jztSB3JX95wa9eQow07Lpuj2zAyTZ1ZJQ3Wf2PER
         D5Ux05lW2A8gMRoonco4Du9YcUzvZugtLV+lqbzdrkvOgwT7WMypGNFHVp2nrosvA32h
         cHWw==
X-Forwarded-Encrypted: i=1; AL+hErHF0G1lW26Qz0tfqVXJSAcBSVDxbKRA6gA7eGdywyl6lUTmlpRFdQWuyKkz4WAp/7SyKuVtt6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy6MKIHroME76TW1bPRO/ZNPeepUtqBo+nZwUayyChzRlyuzNv
	7WiGdR40p4L3MpnB8rXhdhjNyhd+0PbLw91udiDpy8pv/gq61OHczPl86y19uyp0KIfOes7CgkT
	E4gvKcCc=
X-Gm-Gg: AZFdTZe0Dnptn9JdAeXc+Rmd5agxdXzq2xVYnWeltSRtQddoHC5/HZzyb7Z0fqKeydA
	Vj+lDgIIN5q84N1l46SXebiv8clCDvjltfdnSCBploFn1BM+A8ch+OR92fvWTNXqFqON42L/YM0
	2zondlLNTdMx9b9g3l9I+jks8iO+HbbA6vJHrJb5b85Rgdx9l2RjQBOeYrxoBMDAcNdw3XATyNU
	HqH1b3Mb2IXg7Iou7TeT1dkk1TEyzTDvne+r/s4HouRyeavFvg8XFEDylRimhWBI37omRzQfAZh
	A7rYNNY6IlWTrvg3rfHJ0DIyXx9ypnDAXK8kukl+jxh5mUNZToUlsoV76hTfUph/1W3JsNqdO/K
	/OOuZDIdKQAzRF8WgpToiSzbfNwHMy/cYiVnnNMJY3yZZBj66AmoppsuyWVkDJ7f9dPilDSLUp4
	0WtfHiaAKJfhghYm7oHVipxf/fgDNMqVfOy7TcRPkj4V/TwJCQV6loi6F9jAaPjdY91OGhef/sp
	ALeyU1eP+mxjXl8w1grvniyZg+pBJFLCx707yhr1QrYfq+6mBaCu14GHUMG0JAecoiuRcgNpBdR
	g3zBZ3bPOqr3E4S/2A/AQ9Iyx6y53aQkk/GLlkPSUF2YrhKLKl8enuoOmhTxrKN+ZUoi6ReSToR
	SaHoMLkDsIOVOrLqNqk6OmGDUACfM317tuZNiy0lVTYE8wA==
X-Received: by 2002:a17:907:3f9b:b0:c56:8acd:e851 with SMTP id a640c23a62f3a-c59ea5d8ac0mr1506487566b.5.1798654157877;
        Wed, 30 Dec 2026 10:09:17 -0800 (PST)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com. [209.85.218.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm1029444366b.31.2026.12.30.10.09.17
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 10:09:17 -0800 (PST)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso1147645166b.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:09:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnzzBfT0dSEX6MwqOhD7bcvnV/DVxKmPxSnLFgTLS9J31d4pIoBrdcVWJicRdE3u3mmvoq6wE=@vger.kernel.org
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id
 a640c23a62f3a-c59ea825042mr1495237266b.39.1798654156906; Wed, 30 Dec 2026
 10:09:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230094131-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261230094131-mutt-send-email-mst@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 30 Dec 2026 10:09:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Gm-Features: Aa3M54rXRoFaaGt6sC1UnIAB0Gz6UFVjYeEF06GTc86dMWvVM0USJM-q5mkAUfs
Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bobbyeshleman@meta.com, 
	cuitao@kylinos.cn, flyingpenghao@gmail.com, flyingpeng@tencent.com, 
	oss.patchbox@gmail.com, physicalmtea@gmail.com, pulpannie@gmail.com, 
	stable@vger.kernel.org, stjepan.poljak@gmail.com, yangguikun19@qq.com, 
	yhlee@isslab.korea.ac.kr
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> We now correctly account the vhost kernel memory allocations to memcg,
> which is the right thing to do, but of course there's always a
> small risk of some misconfigured userspace somewhere breaking.

So this merge window I've been doing LLM checks of all the pull
requests (ok, so some of them admittedly got more checking than
others, but they all got "some" checking).

And that check actually says that this

> Tao Cui (1):
>       vhost: account the per-device kernel allocations to memcg

is misleading or incorrect.

The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
about vhost-net and vhost-vsock too.

Following the message-id in that commit, the original patch actually
*did* change those other cases, but this commit only does scsi/vdpa.

I've merged this locally, but I'll hold off on pushing it out for a
while in case you have a quick fix if it was a mistake.

                  Linus
