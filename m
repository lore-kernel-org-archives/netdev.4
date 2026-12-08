Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691494;
	b=Wc/Fz/95EF4S1WMZRBCUlPtnMwnfGp5iYL9mCP8rFS1rBZEKSU4ukBFOoavgLlmHFjRD
	 2XcC2NkkjD8zE98zxDtDBfzD8KyYidMnuDSLeWjOxY6y8SYNjgUq+7Dsck+Wf3vIlfVzi
	 wNRB9VmF8d3oWPX2G59puJ/UHu89t54zQzdouTkzNXbmuCkCu2cTP5PYVG75AKh9rs0t9
	 2dCxMiEg9SUYglVV89hfqcrUqUjKf/2I63fpbs8bSHl64eFvFbax1g9pc7aWb3L1shq1h
	 RXUGBAC8puN8QcMEsBdWz5y08FHSZpx5IqkHdMTwBX/k4wwa2oFlWnbcmk8jMXtC7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=P4CXWXooAowGNLaYA7gkv4yuLmV8my2d7HJpibPdgzA=;
	b=Z/zabimEjTtB0/LZ/bvavbERG9SWnqMpjD8FwYIIYBfka4QWbVed4RlgOBwWEi7lb1WK
	 bIPTA0hDGmNuPlT6OOSzgq5/bcU3kRF8WRQc8s/JfV1qHN6//Gwrrdiq20zdXSc+hlqEo
	 paE4CHohNxHcFb2zmK2EkFTq1zlBHEEmlr6gJpQhAvusOxm+nSdEy3VdXtFihAgp6nclP
	 tsrEtHVpybaoFOBfR9RuWSMT4RdESyOpmsXOqLGvLvUKGAkUQVUke9zLUG7Og7PvA9TFk
	 NKN0uyJGsdni0K0izTy+urWMv0AsiKYjRoXegPjQ2CctOT6bmG8L+uJoqMR+fvfyyMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZSBUQcO;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E772A606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E772A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZSBUQcO
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so577092885a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796691493; x=1797296293; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4CXWXooAowGNLaYA7gkv4yuLmV8my2d7HJpibPdgzA=;
        b=pZSBUQcOM8sk1ieBdh2euAzOedjMJ2Z2KWB0Dgx6KgseKRsBC6uNH02FbbPMh1MixY
         CZfolTa+bblSSwE7Deob6UUKLWySaSrZ2vPLONWwt5aObParpGKws7EV8LMlfZCuw32U
         sgkAx4wfegSCpiw87yO4xJB/MhMkIhDFNZDZ5iq7kkBzYrJC/d9x3gd/0FtDpCUA14dL
         McWH4IiQusaQY60GxQS3Wf9JinCrwL+HbV57Riqw9iPlRv0M9dUYJGKUCMdKo1sDfklb
         oYhzAUbrG3Uq7TPvu5APvZhywlAV5gTXDlb/q0xyoa297i+jYQsJyPseDwwCsBViPaTF
         mFIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691493; x=1797296293;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4CXWXooAowGNLaYA7gkv4yuLmV8my2d7HJpibPdgzA=;
        b=Jw8eEQwQaYm1kiQWlzDQCTJ+NSzQED1pZlZND3zsmpjwSxlaE2Xb3NEqDR4xxRUHHS
         7w1OfBa6zx3Ultwb87C8SGbAFF1o+JsXXKaDJXBRpjVawyLfSL3sANysHd8QpSi+JXyK
         YDrKdWbCGFjkMV+Q+Np8f9zAWnn6Gs9fDTjHx6b5Z20Wr96D2pCL7GsYt+vBIzFVB6u1
         gRqCzdK1AZF3zKvBARzcGQH8xHhjV/pge+qHIpe523INogrAQS/IE7lsIIdp4Jv3HftO
         vdV1m7+q7Bhb4CIMIP6jioGu2tWtFlSiZF2TnLSsvtRPJaAk49RxyFdEG0a7sl9C28W8
         bPGQ==
X-Forwarded-Encrypted: i=1; AL+hErHv9lucQutyCs7qujCqwTWHzDqFNBTguwSWeG4uF27Up+R3wGQAaQnvTOhEv/C6LORl+TKnGM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o8/VNeSk+PWMkSAvJGsNLGiuqeaqOh+aZbK/OJN/LXBX6FUxX
	thkMzDKIj3CRFiTMBQxw3ayAl7P7L13W44s7vO8BHOJP2g7VFGDDFDV4mRhSZ9E3v2MgdkyGF/c
	scquKxTMwgA==
X-Received: from qkbd22.prod.google.com ([2002:a05:620a:31f6:b0:945:e9b7:7c18])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1330:b0:949:873d:3dbf
 with SMTP id af79cd13be357-94a82f1d3a7mr1873567185a.59.1796691492678; Mon, 07
 Dec 2026 16:58:12 -0800 (PST)
Date: Mon, 07 Dec 2026 19:58:12 -0500
In-Reply-To: <aw6HdPDBQjGODHAA@fedora>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
 <179610688311.3305.7238715495391461982@kernel.org> <aw6HdPDBQjGODHAA@fedora>
Message-ID: <willemb.92bc92f61f1@google.com>
Subject: Re: [PATCH net v2 0/3] bonding: ignore updelay when no active links
 for broadcast mode
From: Willem de Bruijn <willemb@google.com>
To: Hangbin Liu <hangbin.liu@linux.dev>, netdev-bot+sinfo@kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Tonghao Zhang <tonghao@bamaicloud.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Shuah Khan <shuah@kernel.org>, "jiangjiehua (A)" <jiangjiehua1@huawei.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Hangbin Liu wrote:
> On Tue, Dec 01, 2026 at 06:34:43AM +0000, netdev-bot+sinfo@kernel.org wrote:
> > Hi!
> > 
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> > 
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> > 
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> > 
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > -- 
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
> 
> The issue is found when I review JiangJiehua's patch. I will add this
> info (and Jiehua's test by) in cover-letter if there is a new version.

If this is a largely academic issue found by LLM review rather than in
practive, then this should probably target net-next esp. this late in
the cycle.
