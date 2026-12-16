Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387926;
	b=Jvmxr613Bft5nbVVzPgS0JDTqMZfW3xnfx50QZlOLLc8d1hQmZFCJBhgMB+i+rpSa/tl
	 nJYhM9O0q8/W/Px4/SPYQbuZ7Ar667ik7EDiSC1i9iGLVEwqly/2zzt0xdkggeNPV5v0j
	 BcJSONFnmc+HGq3WMvuxeloKnI/3VyaE+jlff4rMx4qIwTrQgvgpjQTVClu7jaeOoCsO/
	 ZjzuAuiv7OJpUgoT8Yhbul274RGmubxYjpm6V/rNs1wYGTdbex5l1tM2gMjRh0BhcTt2F
	 fVmNW2ArqyU2oN3kuRl1aVnLW67+G3hUKDBBoi/dSXjgt2tRdC0U+2/0CxXu29aG/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EchNxxXO/a22uKFWkk73r8VmIvDBfrA36HdcorV3UPE=;
	b=hnjxLGilr4ANgwQ0l71o7xBXsf8gbw034xRL+SHxEcxhMbwu41V7XBHLAOqC0PAVWlPb
	 OYCAzP6J0ASTbklZ2CRwJA45NBDaaRON3nG8DR+5KcykuAygYyS0JgkkyK/4m5MO/lJE5
	 EIzL+itZiZO452piO5+/JdEnOAUM3Qj4w2oKUhPC6W9X1HnILfqYwNDfA9tAV8HxFr5tf
	 gpIoLFcrvGYzSwWmqr76SHV86Y8lR1f6whJ0wMjOaBAEDldkOCUteKgHfD34F4EB1X6I6
	 8fiasEfyiqHxwe5kb4MwKAQZ8PbCX64fFkO6PQUbUivI9Pcokbd7HaJOtDm5Rdfltlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GoUsFDtu;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFD3606A33A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFD3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GoUsFDtu
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so326603685a.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797387925; x=1797992725; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EchNxxXO/a22uKFWkk73r8VmIvDBfrA36HdcorV3UPE=;
        b=GoUsFDtuDyS16hJNHoIaxYlA3XxxTgDEpcN+XkS3tFwAcZgKaQsMf3U8d2NVf3k8x6
         0Mz0lTwLZDbZ2vvL+IK605+ESYPwPUSIwZ/rsS7Xxdb9YL3bYbYuB8YYOJTbPNa5Z2SH
         AbaSgz+2WFSvEbFwf96QWEqeCAXDE3L8oC3WP55CoaQ7hOgs8RH5uVRLXOmE70fT5udv
         sMFzJr/sTq84TriC9RaMz76oyYTb7LHOzRAaKrYWqByBfIe3OkieJfOYV6mgwasaEVnZ
         fxIjhBaTTF2znKCtPqtmhsi28XO0VmIi0fa5VHaM4NNMi++qztBRsp+u+Gc7Rqh0cSTo
         8nfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387925; x=1797992725;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EchNxxXO/a22uKFWkk73r8VmIvDBfrA36HdcorV3UPE=;
        b=a3+vGzkmhzop31N/J33foE0wxs06Rg63u/gfovIaDFJU7+N7SF/0groTvKp3ya3HLJ
         SM5Cz/w1o6Uj8KZJg8BmwTowCmxT59In5fRmbNhdH0OhKedKBymdxNvzCltJtL3dJTA0
         GIeHSPmVlMw9XBmKGpP/9epecqlgO5bNSpIfMPDqv/AzcOgN/QBkLHUo2UbYIUJ00V4E
         6W2gktTK2yj7Op3x8cVob/k2KfwFabriWJi+ZOhL45VXxARC9s7w7iWPRlyb6EiX8/wO
         cwzd28P+ec1Eit3PRI3RYJ0MJlmc2mBydBGWV6/+rnMpp8TvnR1Au8jS0Doe9WsBisx3
         cwTg==
X-Forwarded-Encrypted: i=1; AL+hErE/7EnDUy+ypkIClRptQFjI+tR0LoowqVU6ktozKam38n1xWqaQxYR7yK04HNfvE1cUsekgagE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUiUCWRhzVVUQvUQFDZXGx4Vya9GW8Q//L0SASO+AJV3sNYSLr
	L3brMkbwPnygOFfeINVDewDNwjOd/AkWbeuXAGGiL0ybmqNOY0pn8PNFzpq15RGVn0I8PU3kpHh
	s5HKQRRnEAw==
X-Received: from qkbbp37.prod.google.com ([2002:a05:620a:45a5:b0:93f:6448:7e42])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:408e:b0:94b:880:1cb3
 with SMTP id af79cd13be357-94d80910037mr117789685a.46.1797387924463; Tue, 15
 Dec 2026 18:25:24 -0800 (PST)
Date: Tue, 15 Dec 2026 21:25:23 -0500
In-Reply-To: <CA+_ehUyZHciabO9sSccPAw0Bo1PqBgKH5Wskbi-K2szPsbS0YA@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <willemb.16d57a3650fc6@google.com>
 <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com> <willemb.35888e0882403@google.com>
 <CA+_ehUyZHciabO9sSccPAw0Bo1PqBgKH5Wskbi-K2szPsbS0YA@mail.gmail.com>
Message-ID: <willemb.32cb336ca2b9b@google.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>, Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"

Christian Marangi (Ansuel) wrote:
> Il giorno mer 16 dic 2026 alle ore 01:36 Willem de Bruijn
> <willemb@google.com> ha scritto:
> >
> > Christian Marangi wrote:
> > > On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> > > > Christian Marangi wrote:
> > > > > This small series adds calibration support for Airoha AN7581 and
> > > > > AN7583 integrated PHYs.
> > > > >
> > > > > The calibration logic is quite big so I decided to split
> > > > > the driver from the mediatek one to keep things organized.
> > > > >
> > > > > Minor change were needed and just additional symbol to use what
> > > > > is common between mediatek and airoha PHYs.
> > > > >
> > > > > I followed the naming pattern of mtk by calling the new source
> > > > > airoha-ge-soc and related config.
> > > > >
> > > > > The calibration use lots of static table and software calibration
> > > > > at runtime instead of using efuse to calibrate.
> > > > >
> > > > > There is one pecularity where some register and calibration needs
> > > > > to be done on port0 first and then with the related port.
> > > > >
> > > > > This is O.K. as port0 presence is mandatory for the functionality
> > > > > of the integrated switch and it's assumed to be always present
> > > > > on the MDIO bus.
> > > > >
> > > > > MAINTAINERS is updated to reflect the changed code.
> > > > >
> > > > > (this was tested from a long time and also verified by Airoha for
> > > > > correct order of calibration)
> > > > >
> > > > > Changes v7:
> > > > > - Readd missing patch for __mtk_tr_write
> > > > > - Better handle EEE
> > > > > - Better handle master-slave config
> > > > > - Better handle locking on trasformer selection
> > > > >
> > > > > Changes v6:
> > > > > - Fix deadlock with phy_package
> > > > > - Lock the bus when using the MMD package OPs
> > > > > - Better clear and handle cross PHY register
> > > > > - Fix non negative offset in calib table
> > > > > - Add imply for Airoha SoC DSA driver
> > > > > - Fix wrong documentation description for function
> > > > >
> > > > > Changes v5:
> > > > > - Add review tag
> > > > > - Add additional helper for phy package
> > > > > - Use __phy_package helper instead of phydev_p0
> > > > > - Better use lock and unlock for phy package
> > > > > - Configure base address for the phy package
> > > > >
> > > > > Changes v4:
> > > > > - Fix typo in Kconfig
> > > > > - Prevent out-of-bounds for zcal_ctrl
> > > > > - Protect concurrent rext_sw_calib_done
> > > > > - Validate port 0 presence for calibration
> > > > > - Correctly set shared local variable
> > > > > - Use phy_package_init_once for shared tables
> > > > > - Better handle early exit restore
> > > > > - Better handle phy_select_page
> > > > >
> > > > > Changes v3:
> > > > > - Address comments from sashiko bot
> > > > > - Apply review and suggested changes from Airoha
> > > > > - Rebase on top of net-next
> > > > >
> > > > > Changes v2:
> > > > > - Split header register patch from cal_cycle part
> > > > > - Fix missing EXPORT_SYMBOL_GPL
> > > > >
> > > > > Christian Marangi (7):
> > > > >   net: phy: mediatek: export __mtk_tr_write
> > > > >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> > > > >     header
> > > > >   net: phy: add additional helper for PHY package
> > > > >   net: phy: mediatek: split Airoha code to dedicated source
> > > > >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> > > > >   net: phy: mediatek: add calibration logic for AN7581
> > > > >   net: phy: mediatek: add calibration logic for AN7583
> > > > >
> > > > >  MAINTAINERS                              |    9 +
> > > > >  drivers/net/dsa/Kconfig                  |    1 +
> > > > >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> > > > >  drivers/net/phy/mediatek/Makefile        |    1 +
> > > > >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> > > > >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> > > > >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> > > > >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> > > > >  drivers/net/phy/mediatek/mtk.h           |   16 +
> > > > >  drivers/net/phy/phy_package.c            |   59 +
> > > > >  drivers/net/phy/phylib.h                 |   78 +
> > > > >  11 files changed, 2686 insertions(+), 531 deletions(-)
> > > > >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> > > > >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > > > >
> > > > > --
> > > > > 2.55.0
> > > > >
> > > >
> > > > Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> > > > drivers/net/phy/phy_package.c (missing return value descriptions), which
> > > > failed the kdoc and contest gate checks, and repost as v8.
> > > >
> > >
> > > Ok but it's getting quite annoying to post revision... sashiko signal a
> > > single medium problem... fix it and they magically become 14... and on
> > > other series you post patch, they are ok... then after 5 days magically
> > > "cross-review" and you have even more problems and you also have those
> > > review embargoed (for not a specific reason since the embargo is to prevent
> > > user from spamming net mailing list and wait for the 24h wait time, so you
> > > have to wait even more days to check what the bot imagined as an issue...)
> > >
> > > This is personally not working out at all.
> >
> > Sashiko is a bit non-deterministic in this way.
> >
> > The cross review is the important one and cross review generally weeds
> > out false positives.
> >
> > It's not perfect and sorry if you're hitting a particularly bad cycle.
> > Haven't checked that. When that happens speak up. In the end a human
> > reviews and can overrule Sashiko.
> >
> 
> Yes it's a bit confusing since i normally checked with sahiko but netdev use
> the different link https://netdev-ai.bots.linux.dev/sashiko/#/
> 
> One pattern that I see is that "the speak up" part most of the time
> doesn't work.
> And I totally understand that with the influx of patch, it's almost
> impossible to
> catch up and the bar is at least that the patch have the green icon on the
> review bot.
> 
> You can also understand that, because of this, developer are taking the habit
> of fixing stuff reported by bot to reach the green flag even if the issue won't
> ever happen. And this loop increase patch, reviewers have to catch up and
> things keeps growing...
> 
> Honestly speaking given the situation, the embargo thing is causing more
> problems than what it was intended to fix.
> 
> If I got the idea of the 24h embargo initially, it was to prevent user
> from spamming
> patches if they weren't aware of the 24h wait on netdev.
> 
> This was correct at the start of sashiko (but even there it didn't
> make much sense)
> but now with the cross review, the embargo gets enforced even with patch that
> were sent 3-4-5 days before. Just because it takes time for the
> cross-review to run.
> 
> My take is that similar to other subsystem, I would just lift the embargo and
> selectively ""instruct"" anyone that spam patches...
> 
> The bot already have some check with patch with fixes tag that doesn't correctly
> describe the problem. Can't we use these automated message with user that
> spam email.
> 
> Removing the embargo would at least reduce the development time in the 24h
> time frame.
> 
> The developer will still fix the patch as soon as the embargo end and
> most of the time
> the patch will be sent with a new revision in a matter of hours.

Ok, let me take a look at this.

There are multiple angles to this. The cross-review especially is
expensive and I don't think we can be a public debug service.
