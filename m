Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326083;
	b=pT6VztyNWRVKchDW7E4NfQuHMCUxjR4DWSgS5wfoZ8/HTCU3ss4jllQldV89BlPTX12y
	 u/j2wHiiMKooFVe+stE75vApulQRuQe6Lklt6dqHUeSKFqQjDbUIa/ZHfGlv1yjtBQwn7
	 sU5xQkdzbQ6Ex/Na8tvSIXdSm5GsqzomA88FOR5ns9bLmXzasWLScHj2sIfebOoamG1B7
	 WcjVzzmm2+AYdXpsgiR72rZ8WiVdbH9BFzx6fg9v3gicdgQTsMwX08CeY7rm9H3GBVuB/
	 jc3Pw527xzjNfbA4MoymiDQWieR2LmiEHCsWUikJEy5HfsREwvnkIeBftE9nWyU24tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3C0JhGhqC6DKzjWASRaiJUH7IrylOLXI3hZLhv3oHVk=;
	b=GtN+is8VKx4Bpe2k/B/uJaStYTNVUDTdZwsICkSvMMxztKo+kEetjHcHfgxPFlYXuSaf
	 XzFnh6CVI+VE5wMSfmObkovqeYfqIDFjwsr0AoKKlRzu6EcMjMbph3dxTKn7F2k6wNI2f
	 ADy6ToaAjYi5ik6RARn9IRQy2Wm9jpCL72sajr67dYiwXNdJJrAlibGvBx23DPwSPycxc
	 Cj1kuBYMc3YfSXHVGU1KuixnXfiruS64uDjrtK76y//0uenWXOuDKrF+eUswS7naPBeYx
	 vgSQkWyXLKlYyHKCzmHVfg32VkqsaIXala0DkmvaxWgCMhaI/tccGZiXRMuZAyhsI8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8vabc0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BB4606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BB4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8vabc0
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923e8083cc7so4198546d6.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:14:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797326082; cv=none;
        d=google.com; s=arc-20260327;
        b=BgOlccnL0P4zPKiR/9UyjrTlOooWGW3uRqivWWlG9wRcBWkGHY8CslLDmRVsQzg/bZ
         OSP2UM/bceATAZS3EQR6vBRtJyH4/eYmFRPmIGEAgk7f0R+a16t4K+BGsiMKMO4coyCp
         OlTk6UsYZ6oZSaPmTUsG1wNCKmkOQXu8A02tIUbjgu/3bSCbAwF5kGwl7oWctpX50g4Z
         +FsvHM1fWc9R+WtDWqtc0RGn2gG72co2fpTqp5wqyEKq0cgBOfZ/c3xRX9lLZiIuCT3T
         IR7oSjUlIlHgiguzNYyjdg0USX8HH7+1pxvflnGgyNaUjXF5j0MSudVS6Veg/2kgHD63
         k/bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3C0JhGhqC6DKzjWASRaiJUH7IrylOLXI3hZLhv3oHVk=;
        fh=kE8fR+cP17jRugorLuzxym63VSBoedDuu39XChh42wI=;
        b=YRm2672Sl42f9fyoyUfJzPd14mpY9UISWxvKzyNGw47FjODzWxxdw0bxgI5M3ZI8AH
         Wj0ObSIZ5C7mY+ciJcnrZu+isLjA5m1EUi0V3A2eeMxClS6p9SOkmIbYeJz8WSzXMJpJ
         vh2zu/jWi26PgTHwSfVGalYYLWxBM5hwT1/P5EdEc0cvJQOTYDDaph63xSwq9Kmt+kfi
         85ZOSFYjufpHOBFSlNYgiSyuAVZ3q8wS9Q7fZtXOtDhmYLKW6ElfdQm4DQyFIh31h1S6
         2BoTGVba3ymDyZF6mtB/zvwLnZjzPlI3LJSPnxmsyLRA7xW4D4EGpdzSswJPg2XiwkfX
         I+zA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326082; x=1797930882; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3C0JhGhqC6DKzjWASRaiJUH7IrylOLXI3hZLhv3oHVk=;
        b=PG8vabc0B60NHSNtKu7Sp5UkVa4vJTWkJd95JFxa6VZJksMgWgxZhvTluv/YnU7rdr
         85ULXgyHiSLYmYVTjWjaySFJfIJm3AroKVoB4lVMNwS7Gan/XrnPqPtBktDdGHHm5fR9
         crtl1VRehaN8EE4G794zS83o0VRHuA0UPqk1CxcukKSA7RNTUFpI1pW4KzsOdbPddgj/
         sLTSCh2g9b9cFtObNvwYYGSpNlCKKDQDSsGBbjI0D0acVN3ObjkRVqVFMOlT45civRH4
         +okyHXYg1FYzPeOpsifLB2jR/Q7MCPiQheN6na6EYKyoiZhu7kbAT38LxHRhoVui0Ksq
         HxCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326082; x=1797930882;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3C0JhGhqC6DKzjWASRaiJUH7IrylOLXI3hZLhv3oHVk=;
        b=flPIgSgdyaq6hO5n+lGWcFHLRS4v3DWSCG9pEdQAZ9l1Db9AAETzPO5AFvTdkLoqKT
         EhNM41raDAfTBTiCkgMfXwdJgT0voJkbn5ywHDgtKXw0jLMbzxriw1Tsp5w/xy4n5TLp
         FdRESp2raNYpwjdIUM8QMKF0fDR/C4A0b759UU1ICXTsbM1Gc4zlDVcjuRMLyCIcAepb
         n6yVOCJpRmObkUPMGD7exFJ+t7EIxNVCIpG/RkwdKzoezPwenHJz4BM79+CkIUirz1ry
         Y0gVhrRSiwE8Ule3TSrimIflUHvGSKM+FGCVe2jW83oG+pGHWY/Ul7FxRN6rasGkQxLU
         Ij0g==
X-Forwarded-Encrypted: i=1; AL+hErEpJYDz1yymUCzR3TroP14vJMZuYW95vmEF6cx7/E8MJk9NT/hGegV05kkVFzvG6AQPpiOoDaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNqtbF05vffIjiiQtRqiXRfFE+u5zO7OLMUqDyu3vePZuHFiVV
	W/G7g45w1zgMdu4BUz3sJkhV7U13068cWN+FNP1KcC9wkgEuJAed94CuEafm+d7luId9PzwLSIs
	+Ui7OEvKu7NlhpwVrUzZ7fDGkuBKU3JM=
X-Gm-Gg: AZFdTZdQM29ZIminMIfRhs6gLEpUsVlbx/FrUgmkiMN7eFBhkVwlOZfiT9YbXjoUIxC
	jE8frmVap7aC/Yq4mCJTwfJ65kwMiXo0LE44bi/AmsEwWqS76ay1kvHpuuIp35dZpYO0FEtDJBI
	iZ/1h3JBAbPX+QUOt0wkoB2Jv1ZYZT/g8AYELOCi10ToSPiP6yQv+iECamk9lhqC68+8Q95QJ5v
	2rieXEWP/AMpheOnDvssBqbz0A6d1Wb7PwVdFmGBuvMpYMqy6N7DygcoecawwHM3ABC9QfDkni8
	texTSHb4poLGZ5PzCcLudICE5vgSPeN7Hz+4FsS5E96gWIuvXEcvHN1pTeUsmO/oku4M2c97ZI1
	lPIKUpnK6qpt0mMy91ZOAuiXwErvx2kasLNCIMUGPO7eQTNpe5MxqpylXJujdsa1EvHtZBStgMJ
	wkjphFtEE/1j4y
X-Received: by 2002:a05:6214:1c83:b0:921:99d5:657a with SMTP id
 6a1803df08f44-92423bef4efmr25981256d6.42.1797326081719; Tue, 15 Dec 2026
 01:14:41 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210125113.1109878-1-ansuelsmth@gmail.com>
 <179690743519.3307.16503797873163065197@kernel.org> <e5c90f40-861a-4fbe-ab14-2b5bb3071909@redhat.com>
In-Reply-To: <e5c90f40-861a-4fbe-ab14-2b5bb3071909@redhat.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Tue, 15 Dec 2026 10:14:30 +0100
X-Gm-Features: Aa3M54rvwKtNhE0hZbgaTn4xnBomSC0iMluAYw0ae2ZBC22Vev9dPONYVyASXPI
Message-ID: <CA+_ehUx0aN=zAKdZSW+Y9=T7Lp8u90LSZrY+UTaGBLTG9qLy4Q@mail.gmail.com>
Subject: Re: [PATCH net v2] net: phylink: prevent PCS polling from restarting
 during stop
To: Paolo Abeni <pabeni@redhat.com>
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	netdev@vger.kernel.org, netdev-bot+sinfo@kernel.org
Content-Type: text/plain; charset="UTF-8"

Il giorno mar 15 dic 2026 alle ore 10:09 Paolo Abeni
<pabeni@redhat.com> ha scritto:
>
> On 12/10/26 13:57, netdev-bot+sinfo@kernel.org wrote:
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >   - How the issue was discovered, e.g. hit in production, hit during
> >     development, syzbot report, manual code inspection, LLM or static
> >     analysis tool scan.
> >
> >   - Whether the issue was actually triggered, or is only theoretical
> >     (e.g. found by LLM and not proven at runtime). If it was triggered
> >     please include the symptoms, like the stack trace or kernel messages.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
>
> Please reply here. We need the above info to properly steer the patch
> towards net or net-next.
>
> /P

The main problem is that I did reply to this on v1 but I feel the info are not
relevant for the commit that should describe the change

Just to quote from v1.
"This comes from code analysis while touching this code for PCS. The
scenario is almost impossible as in the same time frame you would have a
MAC/PCS doing the link reply and phylink_stop but it's still valuable to
address as we can retrigger a timer while it's expected to be terminated...
and that is no bueno."

Further check from AI confirmed that this can cause an UAF.

Also consider that this patch got included in another series (as is)
for net... But they can go separately... It's to make sashiko happy
on the other patch since it was reporting an UAF fixed by this exactly
patch. (sorry for the confusion I might have causing but this is the situation
with AI now) :(
