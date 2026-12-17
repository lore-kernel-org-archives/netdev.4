Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542203;
	b=nM4XV2iSdt6ZyLrTOt+iGGjJteaiGX3hWwtvdwADMoDWCMfURJWDfIRLI3KMDDcBdsWa
	 7GwmJbpkZgQEe2tPV8CXwenMosQxhZ3SkfMQXNi2v/zL4YhxCJGG6l+gteXpUqqC4y2XH
	 jp8Ite3bBxfo6KiFp2oFCJoEoIvYUjHIkwVmWW39y8rZYeX1ik6GG+PljdmLpi/36Xq/E
	 eHDFJ6BQC0nrDbTiczkV7Hdn0rfbaAKK0Nnu+yQYO3CVtSpu2Fr0HhBh7DIexttxveNxr
	 OiKguqEIi/pMGJ5XpJI6CKNvpQUUtRk0Fo/9jyFRLty6jBybqb9Bl1qnomVBQt0qknA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BF6pCGPL9LQNNpiBj49Ui4ckQPyyn0Y1GVTYGBCwgqw=;
	b=MUaxJFIcwYiCg4bQrJNlId7GpoB52G5KOJuUSURnX6Lh+uQgJFdcucJPF59GsYprrD1v
	 Y3tNtLi3N1QjeK7EUhfzHHhVztFJm6WHH5hMeWXmbZFDRNdFB6X7E9q4PZOkf2A/bdgqC
	 eQCRW9oyLRE85Zgm0AJF02j6vRYL7D/sEcumIawTTJIwbagMvtc//VpJ8YMlsskNeeMmS
	 EBR0wMVBMIBq6dnQafC4Cwf2aEgXFoJB+HhhSfMHGznuhEfXAMxI3opG4X/1GuQ1sgXiO
	 oMfY/NEjjLvDzAysOJV6myhuwkCAopyfHukW8+sVlDwoa19oLBoAOq/xGiPDWyt2/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dg1o4hCB;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71855606A331
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71855606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dg1o4hCB
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-560292e4c75so24182591cf.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797542201; x=1798147001; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BF6pCGPL9LQNNpiBj49Ui4ckQPyyn0Y1GVTYGBCwgqw=;
        b=Dg1o4hCBKb+w9G4LrVdntUtffGW6uSIlbdj2ZizX8Ojiu2fHlWKGkhq2gJSP2tE3K2
         mUTbDMcBFIWvZZD9zeECFRqCCVnB2qYiHmVK/yp7lnME3mGm6MF/5uu3Rp80Ijec2kI3
         tNp2kascTmWbPAcqsY61hap+lxIh7YzP18zahf+oVKXQ2lk9yWqydf54TZU18S93OBe9
         OgoOsoF3D5rilkTNOI3PWOjEjQzHJTf95OX95V8bUKRmx6nC125EGsXYolnx7FRDeZOL
         SO5nfHz9Plzr6tHIJvUU8MpxdsOOXb7vSquBQhZoGR67zz/VxIYzC5yq68OgRiyFgXsd
         4UBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542201; x=1798147001;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BF6pCGPL9LQNNpiBj49Ui4ckQPyyn0Y1GVTYGBCwgqw=;
        b=mjGL6mH1rZdUkgnseip1jbzzgUo+4VJ/AX7d/jL8cAaZGXV9+3FSr2001hqg+cwPIk
         /kdOi52pIoCHLuYXNVL08H/Ou6sloH6oDEaOpu1mJ0lTjsVC4ZsQ2vAHy8cGgf40iPkW
         fwDT5JZTFF+VB6qwk9btFEUWA0Z++q6TFqaaYmrnxAeurjfTO9/4G6aPDybvonbJbqIA
         TvZ5E+R/tPZVHbD2OoME8Hka6AWGFa6Cbgsl9Jaoi064Q80g2RLFADv7a4BuVjbRWDLD
         LQKSIsCHs6nl2qHTwqChJgt7w65h19hHxQKN/He63CvCAtLoWAN0M5i9h1pTg7gmrWxf
         3ykQ==
X-Gm-Message-State: AB4q+uF7Nsqb9I045LMPz3UrB+GgKv94GPbPgs6j7OEm1c/hUrw2xCfK
	Ng7jIoxr7zaZx+NMiPBRCGlZWuH5lnL4juwVwt6q0lzYL3OxpbNuB80UHY677mU2SyP2fa8j6dK
	F1XWJyU5znw==
X-Received: from qtss1-n1.prod.google.com ([2002:a05:622a:a9c1:10b0:55d:38be:35af])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:a20f:b0:55c:cfe6:80c0
 with SMTP id d75a77b69052e-56050a1eaf5mr45563531cf.26.1797542201087; Thu, 17
 Dec 2026 13:16:41 -0800 (PST)
Date: Thu, 17 Dec 2026 16:16:40 -0500
In-Reply-To: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210014221.546-1-chenaibing@cmss.chinamobile.com>
Message-ID: <willemb.16611cb8cfc4a@google.com>
Subject: Re: [PATCH net-next v3 0/4] cxgb4/cxgb4vf: fix the W=1 name and
 fw_version warnings
From: Willem de Bruijn <willemb@google.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Aibing Chen wrote:
> Building cxgb4 and cxgb4vf with W=1 and the allmodconfig COMPILE_TEST
> configuration fails today, because -Wformat-truncation is enabled there
> and CONFIG_WERROR turns the warnings into errors:
> 
>   cxgb4_main.c:1074:48: error: '%d' directive output may be truncated
>   cxgb4_main.c:1356:47: error: '%d' directive output may be truncated
>   cxgb4_uld.c:141:38: error: '%s' directive output may be truncated
>   cxgb4_ethtool.c:209:52: error: '%u' directive output may be truncated
>   cxgb4vf_main.c:371:38: error: '%d' directive output may be truncated
>   cxgb4vf_main.c:1560:44: error: '%u' directive output may be truncated
> 
> These are not only build problems: the MSI-X interrupt names are cut in
> /proc/interrupts for a full length port name plus a multi-digit queue
> index, and the ethtool firmware version is cut as well.
> 
> Patches 1 and 3 size the MSI-X name buffers for the worst case their
> formats can produce, so the names are complete.  Patches 2 and 4 use
> scnprintf() for the ethtool firmware version: the ethtool_drvinfo layout
> is UAPI and cannot grow, so the string can still be truncated there, but
> the call site now says so and the GCC builtin check no longer fails the
> build.
> 
> Tested by building all four objects with W=1 in a COMPILE_TEST
> configuration: all of them fail on mainline and pass with this series.
> No cxgb4 hardware was available to exercise the drivers.
> 
> v3:
> - fix the "%s-Rx%d" size (30 bytes: the queue index is an int).
> - add 3/4 and 4/4 for cxgb4vf, which has the same two warnings.
> - describe scnprintf() as silencing the GCC builtin check; a long
>   version string is still truncated, as before.
> - realign the FW_HDR_FW_VER_*_G() continuation lines.
> 
> v2:
> - size the MSI-X buffer as 2 * IFNAMSIZ + 11 instead of IFNAMSIZ + 27.
> - use Link: instead of Closes:, as the lkp report is about an unrelated
>   thermal link error and only captured these warnings incidentally.
> - add the cxgb4_ethtool.c fw_version fix.
> 
> v1:
> - initial version, cxgb4 only.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Link: https://lore.kernel.org/oe-kbuild-all/202604141419.a4vuNBN7-lkp@intel.com/
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
> 
> Aibing Chen (4):
>   cxgb4: size the MSI-X interrupt name buffer
>   cxgb4: use scnprintf() for fw_version
>   cxgb4vf: size the MSI-X interrupt name buffer
>   cxgb4vf: use scnprintf() for fw_version
> 
>  drivers/net/ethernet/chelsio/cxgb4/cxgb4.h    |  2 +-
>  .../ethernet/chelsio/cxgb4/cxgb4_ethtool.c    | 28 +++++++++----------
>  .../net/ethernet/chelsio/cxgb4vf/adapter.h    |  2 +-
>  .../ethernet/chelsio/cxgb4vf/cxgb4vf_main.c   | 20 ++++++-------
>  4 files changed, 26 insertions(+), 26 deletions(-)
> 
> 
> 

This series conflicts with current net-next in
drivers/net/ethernet/chelsio/cxgb4/cxgb4.h. Please rebase onto latest
net-next and include the maintainers from scripts/get_maintainer.pl in v4.

pw-bot: cr
