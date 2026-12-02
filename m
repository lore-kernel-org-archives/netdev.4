Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796172468;
	b=QgDtlpEk6xW25CuRBozRz8qHxMS52UnTFdL/NO5xGeF2lPCWXv8BK8FvD5S0wwLlB0B3
	 kXfnmmmaP17/qOtD+VHXUuxtm1838dN0d4HQSQjlcPRgwq7XkPMK1rCCqwmP2V66RDc+s
	 kIWYgHjQWII7BahGWa6FJ24IufwW18Q5H9LZMUSaydxH+6bMIuRnpLC+4YZ3SIGRuC5Uo
	 wuoXkqAY9rk6oIV6pDeSFuMGC/sqJb+/ENnCcsgVUVzyB/vTq3hKCW3FgaRoo1Qzo7WjM
	 BG92WrxFJgBb2TdfuibSyTDg9U8ynbBSYDutaGIZNpqNWlyaIWq77yVu02Jr0rhJS7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
	b=d/OYeM2H8Ra2AArPg02VbeF7fs6xQBByhqRh5CvOiGXXGOlv2ZAKasUM5CaOhs8J8nth
	 3lBnHIfyjT0eEdJ4deVfv0+GrVkJuJJoQPVm/nIZyfWl9XQaqffFAykekDrLjYykKdTaj
	 1e2ONDgwAgKo0uom+9h0+zdaAeNu5IAg/0F0tNawqH/0uKRX6ZoUA8l5/vXfczYx92oNg
	 vTHNZfUBGM/SUTIPLUO8gxR9np4+D16BP7mDzlijqpQMkh6eRCUl3QPO8L8NFxCSK0R9q
	 t7YegmucJ0tTgsqMZxZ4Pp9OVbRkEnXTUaGdI/fWPP7Qvhg2ENDtvcuMKJ0v2FEdFGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfLR3JD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3704E60A2619
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 00:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3704E60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfLR3JD7
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-53634b8328eso117057911cf.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 16:47:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796172462; cv=none;
        d=google.com; s=arc-20260327;
        b=iJexepArkeI2hNp37l7XQw/gaExSmrpZkP6/097LHGjzAnG8LRiecu8YytHNuObeZj
         YMgLqgsBcCr/D2E1pNscd7yu49ivENcogFROOSSEggTpF2UtY3Z4qIwstr/xM3A/y5r4
         nLmzPIojNr53dOGF/9w7OSOxcdC02WlNY8SNxsygHUY0lLdd26J6nloWxWYBeSiMVyXf
         tkR9KXHAqa/l47pYrbqVzttDG09Q3mkcrG7iD/e2PDDJehCV2+OM3OPv/+3YKkrZyVJA
         zMkq/hoMZAcIx0SW5Zg8I0zppxs1Cu7H2+iYGSRlzFy8lkl41ci+XlK9Me5rFC11tS24
         hc0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        fh=0sMpCGv6UE6tixJurssl2KlpY1byMpRO5fbHVPs2vao=;
        b=r1pbE+hLTHC1a7c/4ME0oJhuUWMu0YXKf+NsmwmW5aHfFr/zcyqEXMcJLNfbfD0KYJ
         ChSGkeyhwgauD2ey2UDWX0ID5wgyajiRCKaEn0sLE25kiQXDz1YwiaCgTGalRXbOf9dE
         ObksI+KXfr6eJm/UTUfoTkO+Z4+3o4zhRLH4UTlf57r5qv8GWDM9QAqrDlJXktjqEFr5
         B06m6sbslWHDvK9MU7JRzaIrGCl5gv3j2ck9adIzrH+ghAUxZeXcHxw3Gzi6OPOZy1Qc
         RS2SDyTWcTGV/1ypXsh7Uo15Km54OCCxV1M3ivnwb805UUxwO/Myzz8cSH+oNMcqw24w
         EswA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172462; x=1796777262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=lfLR3JD7G/FbAQ7Q25enRieQFR7gz+UMv0Fk9NIeZgvUC6sLQYnQ24x5Z7eqEjzWq5
         UxdVl2ryP+ph8tEqy1edIVxhibALr+NxCbSaamfQccRn1yoOaSbOFujv9MRwpb9nQdpZ
         Yvz5savWuCto8R+UpXIlreSeve2yjN+CxzKaVvJEVDn6KWT3pMTRu9iq1b47s2DcLcKw
         cHh9cDxQQNTPmdkvY5VQ0sQsGHxzA0JA0w/ZXIqX6OKCTvDTqO8htZ6oz7d5KS8KFW6j
         oBwjAXn32KTdyOHaKSg1NQwMUOo5i7seAqsp0OiZ1D0PqN3o/yHi5ovIX+wWz7dNiOya
         ct/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172462; x=1796777262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=ALdBGqfGjFtFWwduHyAsIw168j3w/hbqICyTI+CCjOIXT+4klOa+vP/naEZQyO9jZg
         nD1O20BdRtr8+m7e8mTG6iJyJwj4r2p7KAc7Jh9Owz23GKJ7nGLdt2ayOYtNvAz1fSM8
         xPygZpmeqR6haHb45jTeqdZ5escjqtWEJze+yiykZZhRLeQC634x5BWkQ4yVWPixkJNo
         3xrfu/6/IFIh28eaOpkBQVAzGMGjipqUMmNh5okOjpf6K/MrCtjMrjf9CfqPLt21Xozf
         ngWvpLxmnZkGB198xp98HiZSmBcUtqpm+S3WWHsk1EOUqMW2OsnDzTdUJJQmlP5iOqvL
         pKug==
X-Forwarded-Encrypted: i=1; AL+hErFqPHaQc2lGUGjE/BkxS2Bs2JmLjYPUWW62NsnDayzeVf3UOLbUVQgvUDQ/2exyeZpKVeOPqbw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+renBEinyhGAtSz6RVczarxJZ1HRTVYojp1Iu5U2Qzf9FTDn1X
	4tdxO13YMo0GKbZdU6xPurLBCKDfyYV1BkKxsZwhMIUm8hnnNv0kQ/m9dDrmq1jmgKVPjgWeCJZ
	0iTfbjuTWzNygAZz7l/U1xTr8o6MwxBo=
X-Gm-Gg: AZFdTZe8fihv20Dv8qFLIe4G36RsFjKLytkP37jMlPNPFEB+zs6szYm2bJFOtMzOaUz
	n5UHUe6+FXNI7GkPLDGnGnKk5nLaxWewg/oaDDOj16OGcbYYOLgHZGp9TvXrpsnMIUD9M3aYmO6
	PPEEYKABsrmnC8bNFdi6Lj7WXH9+yuoREWLCsJcshJo4UWgC2UC/r1ZQ99A2ADjxwTtDjnWqlot
	w6GLfjhgMdlKRupvyfPq48uVC+8ukP7ddF64w0s0MHzwe5hj6tAfijZYkofSCno9/1A4wo6TvLl
	QtgIjRq+fjLphQlzR00p8lgffFL5PAtpgd+gjlG3s2vdkBckw2uKcKZy2zI0TO0hokBrGVP7Lvw
	YyeJKeujOOwKOvjRYp+YYGJpTmb2PeOZm7ybPWLANfuF50LtQU7H0APkZltqzJK3aEJQrVH8CRh
	JCck93Dka4xTdsZha/hi69Eg==
X-Received: by 2002:ac8:6906:0:b0:551:53f5:7e4f with SMTP id
 d75a77b69052e-55d76a269eamr645222151cf.22.1796172462067; Tue, 01 Dec 2026
 16:47:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <awT8prWsj11TBdmP@nvdebian.thelocal> <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 10:47:28 +1000
X-Gm-Features: Aa3M54qmUPEoBGH-IsZUx4oBESfv_rPJJ2QJl1jfdsOqORh1OzgdLVC_fx7cFcA
Message-ID: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 23:25, Christian K=C3=B6nig <christian.koenig@amd.com=
> wrote:
>
> On 12/1/26 10:33, Alistair Popple wrote:
> > On 2026-12-01 at 19:11 +1100, Christian K=C3=B6nig <christian.koenig@am=
d.com> wrote...
> >> On 12/1/26 08:13, Alistair Popple wrote:
> >>> On 2026-12-01 at 15:05 +1100, Dave Airlie <airlied@gmail.com> wrote..=
.
> >>>>> The problem is I can't figure out how to build that low level API.
> >>
> >> Seconded.
> >>
> >> I can give you quite a bunch of requirements based on what the high le=
vel DMA-buf API and uAPI has on functionality and based on what I have seen=
 on use cases in the wild.
> >
> > I think a bunch of requirements would be helpful, because they've kind =
of been
> > scattered across threads at this point and I concluded it was kind of i=
mpossible
> > to build given the constraints.
> >
> > In particular the one thing that PCIe P2P, IOMMUFD, KVM, etc. all need =
is the
> > physical address. That is the vendor agnostic thing below but providing=
 that has
> > been consistently NACKed and I can't see how you can make any low level=
 API work
> > without having the physical address.
>
> Yeah good point, let's start with that one. There are multiple problems w=
ith using physical addresses.
>
> First of all a physical address is only what the CPU can see, but there a=
re a lot of use cases where you need to access resources the CPU can't reac=
h. For example hidden device memory or even system memory where the CPU int=
entionally has no address for because of digital rights management reasons =
etc... Taking a look at all the use cases I have seen I would say that DMA-=
buf actually contains more non CPU accessible resources than CPU accessible=
 ones.
>
> Then especially for PCI a physical address is only halve the information =
you need. The importer can also need additional info to stitch together the=
 TLP, like SH, snooping bit, atomic access ops etc....
>
> Then there is the reason that we have seen a tremendous amount of cases w=
here importers abused the physical address and/or struct page pointer which=
 was unfortunately accessible through the SGT. To be honest I can't count t=
he number of CVE entries given to such bugs.
>
> There are some use cases for KVM for example which need physical addresse=
s, but to be honest they look like corner cases.
>
> Ideally even the exporter shouldn't work with physically addresses I thin=
k. For example even when you have a PCI P2P API which fills in your mapping=
 it should work with PCI BAR, offset and length and and not a physical addr=
ess into the BAR.
>
> > I know in the past you've suggested passing all the importer context th=
rough to
> > the exporter, but that is also a complete non-starter. It lets arbitrar=
y drivers
> > implement the mapping wrong and likely get all the life-times, which be=
long to
> > the importer, wrong. So until we can solve that I'm not really seeing m=
uch of
> > way forward here.
>
> WOW, wait a second. With the exception of the old interface which pins th=
ings down the lifetime of the mapping belongs to the exporter and not the i=
mporter!

I think this is clearly where the divide is. I'm with Christian here,
the exporter allocate the resource, then it owns the lifetime of the
resource. In order for it to have complete ownership of the lifetime
of the resource it needs the ability to remove the resource from other
users (i.e. importers). If the exporter wasn't to free some pages, it
should have all the information necessary to do so but traversing a
list of places the object has been imported and a method to forcible
unlink it from that side.

This directly conflicts with Jason's idea that I'm not giving
exporters the importers iommu_domain. I think we have to break this
deadlock to move forward.

I think I'm still with Christian though. I think you need to export a
"dma-buf" with a list of supported both platform and device specific
types that it can be imported into.

Then the importer has to give the exporter the "dma-buf", the type of
import and a set of meta-data about the type so the exporter can
create the mapping and track it, so it can clean it up later no matter
what the importer does. The exporter owns the lifetime of the object
and all things created from it. The exporter then gives back to the
importer a result of per-type meta-data.

for dma-buf the import meta-data is the struct device, the output
meta-data is a mapped sg for  that device.
for PCI P2P, import meta-data might be just the PCI address of the
importer, snooping, atomic access?, maybe we validate it can be
reached, but then we return PCI BAR + offset/length lists.
for iommufd, import meta-data is the iommu_domain, the exporter maps,
and hands back the correct table of addresses
for UALINK, import meta-data is some ualink handle, and the result is
some other ualink handle.

The common theme being the exporter has enough information to always
be able to clean up anything it exported.

If neither side gives on this I think it will continue to be stuck.

Dave.
