Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709737;
	b=vs6B21CQz5DcbSyTVqbDhFWCCkSULD87EbKOot8D9VOeX5fy/KX+6ceDL22VXdEisLHI
	 OsU59aC9xyORQ11Z9BkyKdpuo9Zxk7izTioQNVKshkU7dFijQ/7C4bwMcl4IUc0WAzq15
	 2OZ1bqzZgnTBt2HVfToLzkan8dPVtmKcJgikU8y095FMIZba3UnW3L0XNAvY98fd0A4JV
	 hchw1uKvEiaOU0rafE72D9Ro7ztbrtxP9RFbE139hjiqifceloGmmFjqk7pokVaZXdqjg
	 Jt9TqIyCXW6TWAszhJItF2V77aBU3ylItPBxARDEC0zfoGTDJU2iuU3CICDVzH4Tm/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709737;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 CC:In-Reply-To:References:Date:Message-ID:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=880WbkhMuJ/vzzQsKdSNpR7xlvgpqvT2isvoppvyYE0=;
	b=k3HucNq6zkeLxaV7sHMMkxMofvlikjHFJd8ICHjPVWqO+5uBQj3c4hj25k+k7I+7Rvj1
	 E02aYvmvIBk3XTu7+y1tA0De3s8t0XApaieYGejDJAs8w7Coq1i3BO0tgviCR1T3TkM8s
	 9yKITZ+GcCdoNFqQudj0iucUUbVzyO1UArYL71dlILTyhimfvhn/9L+CnA/h4DPpdtk3b
	 rW9+H109a9yPtEjdvYoKjLcsNYg51arRCrm90t4t0Oy7gMtWjKa6ZQq5qUsz3cd1YCugs
	 Crr3LNbD1g52VXVy+q875i3+iL6SzGBIjgT7KbG7V7THWCK8B6QGbadVYsgGUAjNomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ttwj+1kV;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEE7606A685
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEE7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ttwj+1kV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798709737; x=1830245737;
  h=mime-version:content-transfer-encoding:subject:from:to:
   cc:in-reply-to:references:date:message-id;
  bh=880WbkhMuJ/vzzQsKdSNpR7xlvgpqvT2isvoppvyYE0=;
  b=Ttwj+1kV50xJO2q9fMC5TQoFzqVgRUaNO+Njl5KhkuevuSiL7IdGxEGQ
   yuVLkGNyVS+i+15m3vDKRuS3/xml4ByfKcNXEWtbcgGWAvYlBEGK6Y+jl
   oprRK4z7+2VBI7EDlR3Arx2dUB6Xg4O9dPYJMdu4vSjhIHUruh+TAnKj+
   /mQ3KBrf1BGkPzW/oRMFLjHTmUy2irJ/4dVmmcn0tWTWllSmkRXbjvN97
   F2AHfcLAmC+j/Hjm+eHwR0DucKj6kNM9zkAvMS0Tj1/QWRrl3TJWreJRz
   aIZllfaLDm1Bvyk7dTkFMGH8j0SCKTxPRJqcxxG5/TEYZNXr4IakaiDIV
   A==;
X-CSE-ConnectionGUID: itS4mn4fSa6JTM4yZwTCag==
X-CSE-MsgGUID: fKpL3vDVSZ+UWVbpiF5inA==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38043251"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:35:35 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:1470]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.31.200:2525] with esmtp (Farcaster)
 id 8768e3f6-bf21-4c20-b6bf-7e1211acfe2b; Thu, 31 Dec 2026 09:35:35 +0000 (UTC)
X-Farcaster-Flow-ID: 8768e3f6-bf21-4c20-b6bf-7e1211acfe2b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 09:35:34 +0000
Received: from dev-dsk-giladben-1b-8ae09a52.eu-west-1.amazon.com (10.13.227.3)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 09:35:31 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 net] net: ena: extend support to 256 reset reasons
From: Gilad Ben Yakov <giladben@amazon.com>
To: <netdev-bot+sinfo@kernel.org>
CC: Gilad Ben Yakov <giladben@amazon.com>, Jakub Kicinski <kuba@kernel.org>,
	<netdev@vger.kernel.org>, Eric Dumazet <edumazet@google.com>, Paolo Abeni
	<pabeni@redhat.com>, David Woodhouse <dwmw@amazon.com>, Zorik Machulsky
	<zorik@amazon.com>, Alexander Matushevsky <matua@amazon.com>, Saeed Bshara
	<saeedb@amazon.com>, Matt Wilson <msw@amazon.com>, Anthony Liguori
	<aliguori@amazon.com>, Nafea Bshara <nafea@amazon.com>, Evgeny Schmeilin
	<evgenys@amazon.com>, Netanel Belgazal <netanel@amazon.com>, Ali Saidi
	<alisaidi@amazon.com>, Benjamin Herrenschmidt <benh@amazon.com>, "Arthur
 Kiyanovski" <akiyano@amazon.com>, David Arinzon <darinzon@amazon.com>, Evgeny
 Ostrovsky <evostrov@amazon.com>, Ofir Tabachnik <ofirt@amazon.com>, Yuval
 Sarna <ysarna@amazon.com>, Shai Brandes <shaibran@amazon.com>,
	<ena-linux-upstream-maintainers@amazon.com>, Osama Abboud
	<osamaabb@amazon.com>
In-Reply-To: <179870859054.3287.8684365588948964101@kernel.org>
References: <20261231091402.3128-1-giladben@amazon.com>
 <179870859054.3287.8684365588948964101@kernel.org>
Date: Thu, 31 Dec 2026 09:35:29 +0000
Message-ID: <179870972948.22845.14538076362700746957.b4-reply@b4>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On 2026-12-31 09:16:30+00:00, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

The issue was reported on netdev by Haocheng Yu:
https://lore.kernel.org/all/20261219044056.3893997-1-l1za0.sec@gmail.com/

We have not seen it in production. We reproduced it on a c5.18xlarge
with kernel 6.18.51, using a test-only hook that requests a reset with
reason 16 (ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED). Without this patch
the driver wrote DEV_CTL=0x00000001, so the reason bits were 0 (normal
reset). With this patch, on a device that advertises
ENA_ADMIN_EXTENDED_RESET_REASONS, it wrote DEV_CTL=0x01000001, with
the upper part of the reason (1) in bits 24-27 and the lower part (0)
in bits 28-31.

Gilad

