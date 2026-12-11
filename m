Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026223;
	b=AqFJ4qEwWdVQHcf8SPfuT8PXSxBD5r0boFLWhnjMNIHDlF1gDABALlFJjaP1iDaXUyXT
	 xuQdxdwnFffGvlH1qNq+wcJu9lc31FI7M7PNzpif2TGx/kZCYecCvVbxzHfwh/yzGHVjJ
	 Jp+3iGksUDysk6eBH+glZ1CbzFpem835RqisE8vOiP86vURNOcu5YsmF5zOaNzdlSgNuV
	 O2MSD5YtWNG+r9BHY0MGb15UP+LLNuNiEqp3UiaV7ingRSFzeireiwfCaOHZEor1isBIC
	 ZAPQzNO+lVBio5+x6as0w53/BwS1K3g6QMuEovEzPwn4q47FJUH87Z6gvPos397fndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=lZMGl+XXoX7q7uNrvBNCWh7TaiBVybFAivzZAMzMBWE=;
	b=VpxeETl7vDpATWJJARnAL1pyB0eHJ530+QyM/ms56DslKpstBDdud1HVPLOIe7d8L+Vj
	 btSEnCZh2vs3SfPJsXC2jHvPA9fEskS2OVhKqehyvyPGEANYMAv9ewzmZ0lCQaludGqWT
	 +9rdzYxZF6Q52ydY2GpHARk4iZJBkx+jvISO/P9d70vjpyJKDdrclOR3XFJr/97Gn+wLA
	 htpwV7jdhij5T+x7Q2r5AN73DAjDIpUZnXOmerYmZz2P9gjSj8snL3nZLVGXO02R7vxcX
	 AxBB3yHZD2AoWMMuc2aezp0kTo4mAu8KgGAYxDW57S3MVjamxc7Pnsb50jfYtrFT6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EpZHOqH/";
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B904D606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B904D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EpZHOqH/
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so182122785a.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797026222; x=1797631022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lZMGl+XXoX7q7uNrvBNCWh7TaiBVybFAivzZAMzMBWE=;
        b=EpZHOqH/GI1d0tuJ6PZh0VOvRTe4RLm9EWNodpR26uE6IOYzOAWN2rr2XFSBEH7dob
         yRNHdwH8qQO+zxdEukvWyQrL3Np28M6cUA02Izyg5KAiwm33BHRk7r4x7+p7Ro87kiaj
         kpk7OeBMG75oLQfK4cmt6vM+YSHsj+MIZh3YwCi5MJ9ab6bGiShjoGVNELmKmaBEyAFK
         Rk3DTy74u+bnPLgTIIDBVONzZAauQLeNoYQZ3JCHUl8Ei3LlpwonUWOr5imRNOWDPR3D
         J4vyvj9aA9tKYkfeCy7+q3UDks/5njR1STzZQYyGQ6/RVlOXQ3IR0Kusm9XqD8J+jIK9
         mBFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026222; x=1797631022;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lZMGl+XXoX7q7uNrvBNCWh7TaiBVybFAivzZAMzMBWE=;
        b=wdEgfjCePiTkXvJFtKf0wFPKNpctMibZftG3QNuu9IsQBflgJd4RGit0G0nIhYin3a
         7ptAWG/kMVOr9OQt3adCXObQ2BSQ6AoUWIJw7RZov2/2nM/+jjxohU3tMvL9/yoor7Vv
         Z7PK5u5ODzflvZzZdPrxfzqgwkmNRTlyPuW7zlepHyX3nzGpz5cqabIyh0EsKfTua1cR
         eKafv+nkfd4SRS0YIYASGZZ09EjkTXbxNSyUC9Bmmyr/ytlqzxdcqJA6ZUBKrLHIPsvX
         tB04Wh85uNvqqsSLOdpMzzhHfDVxrYwcVgi6nQUxvxi5B10GvDcjEE4QjLuINwYfr3u7
         BYsQ==
X-Gm-Message-State: APuU4Z+dALWPRun8KXsjPPkbl5JNMe5Dj8OPZjUkWcI+l1GMabRqs+QX
	0boziT1I2PdHoxNEQsD0N7nsmDMlK3C5aVtwbVcc2CfX3PydjEjPN7srddvsWRS843zNJRPk6OZ
	uuCJQLayBNQ==
X-Received: from qvblf4.prod.google.com ([2002:a05:6214:2cc4:b0:923:f3b0:3c65])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:46a1:b0:949:849d:e3c7
 with SMTP id af79cd13be357-94ae6cfbd46mr644889485a.33.1797026221433; Fri, 11
 Dec 2026 13:57:01 -0800 (PST)
Date: Fri, 11 Dec 2026 16:57:00 -0500
In-Reply-To: <willemb.3778a78534494@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205-gemini-ethernet-fixes-3-v10-0-9edd2057429c@kernel.org>
 <CAD++jLnEAs4e4k-wExtDjEkZLvB7ARS2UmSObWe6K_m_A9iwBA@mail.gmail.com> <willemb.3778a78534494@google.com>
Message-ID: <willemb.33fe5148b812a@google.com>
Subject: Re: [PATCH net-next v10 00/14] net: ethernet: cortina: Fix Gemini RX
 buffer management
From: Willem de Bruijn <willemb@google.com>
To: Willem de Bruijn <willemb@google.com>, Linus Walleij <linusw@kernel.org>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?=" <mirq-linux@rere.qmqm.pl>, Myeonghun Pak <mhun512@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Willem de Bruijn wrote:
> Linus Walleij wrote:
> > On Sat, Dec 5, 2026 at 10:46=E2=80=AFPM Linus Walleij <linusw@kernel.or=
g> wrote:
> >=20
> > > The Gemini ethernet uses a custom software free queue shared by both
> > > ports. Its page metadata, DMA mappings and fragment references are no=
t
> > > managed consistently as pages move through the free queue and RX queu=
es.
> >=20
> > I have replied to Sashikos comments on the patches and I think these ar=
e
> > good to go.
> >=20
> > If the problem is that the long patch series stress out the network mai=
ntainers,
> > I can resort to simply sending one patch at a time and then send the ne=
xt
> > once the previous is merged. Does this help?
>=20
> In general smaller series can help expedite. Not needed to do this
> here now. It's already at v10 and most remaining comments are small
> and target a few patches.
>=20
> Six Sashiko Medium findings remain unaddressed at Patch
> 14/14: in Patch 2/14 Gemini uses external mdio-gpio (not built-in MDIO),
> so please bound -EPROBE_DEFER to reach irq_only and defer
> register_netdevice() until both ports publish; in Patch 7/14 are the
> four issues (slot exhaustion logging/handling, GFP_KERNEL fill on open,
> kvzalloc_objs for freeq_pages, and skipping full SWFQ teardown on
> unchanged open) resolved by Patches 8-14?

The four issues seem to be present still at 14.

A bit more concrete, to consider (may be wrong):

Switch freeq_pages to kvzalloc_objs()/kvfree(), pass GFP_KERNEL for
geth_setup_freeq() fills, avoid gratuitous full SWFQ teardown/rebuild on
unchanged open (or verify DMA quiescence), and address/log slot-pool
exhaustion.

