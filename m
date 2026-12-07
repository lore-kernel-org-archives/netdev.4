Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620349;
	b=39pej4WF2oqF3vo62vZuwVcfjIOxR0wv28+sgXxxcI7/helr/3KYWGgxKpgTfFEPNaCf
	 rjeJHB9SPInigacKYEcJFKsbbD1kMyBoblxrSQz9EpzHtyXgi+Ln36CUYeXaKaQwE64fg
	 3H33FSnfuvmXoFeTKSGE9vdFgNAzurnqVN8mhU3x15TErdiq/BP8sIoVlboRPdsQMnEFx
	 0FPzM8i4AgaaWBhZmcMdS8x+av5Lv+6s6e7sLBna6RztHZyZ7hxnTwDpXm1nervYqfNHf
	 Gu1VaTmIyMC9K1AUbrQWgRytKBr/ze+dXhUtO6bhi06avLRKidLmH9qM86m9GV/sJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
	b=lPhmkrTbcMmp2GSjZRdgOq4vnFboDY/+UiVOXynd6geHKIHwrmJS5/6tNT7Jw59lBO6/
	 M2Ftjkn0Nc2914SW2WPKke1qQD72i1QrAPZFe6mBTVNoj29q7jQL5L2Pz6I9tAyUEbBgs
	 EHTbAgl1H9vNWzSsCwnBKg1YxrKE8/znpWfl6Djg9UAE3WGlbCSHID91GyBjueOVMD+oW
	 vzJcN72VuY4rR1QdXlEMxFaKhB6PWpJJaGBAhqm7Ej4eDWiFlyvBST3X9REd6kGb4eoel
	 ojbVpz8yVZhrwadum9235wFlqjeXEpMJf2WBl78OQKBggbbT5rkf5ASf5dLrwK5ADKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFW6cqAF;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA52A606A684
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA52A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFW6cqAF
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b3fa8df5c4so1340908a91.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620348; x=1797225148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=YFW6cqAFXWqhiDEqCk/ZB+n7cYC4ZDX40+03ohZz+Gg2kEjOZ1YqCsaCOQTg9YzM4/
         ClRfsa7NaAGho+Qzr5a8kjHQhazuptK9gu/ogEoR57GSuDp+UPm3vQ4adFraQ2bDQ9fR
         +hNVltDHhB0ztaTTnuCbetj7njg6kwi0zNq3zbFITAivy0wtNhmaiwrjtrliC6sQwnvy
         HzawAsqmtv+RjeN7fN3ECrmmMOBeFji6QN02nCiKlH1Bu48Gp+p9JUWX2JFLjZTv86wt
         EPMbXSrYCwYJ3kPR3rB4V5kuNe1GVli6rdHsC7LphSPDcY7d2O2+s632mkvFYbhwaQSr
         bVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620348; x=1797225148;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkScANBDaq1LxJYec98rdCRII2MvNhn4NXEeM59IFjo=;
        b=ugVHXAayX3RtP9dExsh0c399MAamzBRhHfuUwILKKKxgtBJyldR4ifsl9sWEhwcr3U
         J1YtcwicpIrEbEOTiZWnS2vtCP4p/JEeQ3RCf32wsKC58r0qCW34ujuhjE0bAvkO5+O2
         ikNi7HvV19m7K8O960qo4SUjo1vr5LsLfo9qyFgQhym95LV4kZQZY9wWcx3U1G+qPb+i
         8woYsUukWFFbQ2dUpVtA9lHoOPHos2TtlwrNoVLUNUp0Bsi+X32gtU3sACjlP8W7nte2
         6DDFeI4+xLvFnC6AdG/fZhnxWksRxB3ne0SAosUhVNY4pqzFyEqbydyke/no3P9R0OqY
         89AQ==
X-Forwarded-Encrypted: i=1; AL+hErFgn2COmnzarwQcJ4sHqBxfPAxEO+X95kaP/5wm5pQlK+A13a0VwpiKn9RHaYF7pbXN/Kn2mYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdk1t9W76MhslRq9mCKxbN5B9rjJkBHf6a87mGljENRZmGoKrh
	URX50r4qVACmXTvtx1N18JGtzDkhTGshKHQc6RV0jTyglvLMRp4PIU9I
X-Gm-Gg: AZFdTZe/hS/S1HfN+YSI/Zblaqy4pgEjk1AFIHAbuP9t6paay4Zg/OqPA+gKqg2ljd2
	v2DrnBzM6NHIoAYY+8dKrbmK316GHCHKHq1g7ELL7y5N3u+QC4QzEzMAB5hlWvhV4DFipkAtFk9
	yrH3nIrOU5y+f5TuqXk80qBW3kPiVVJXDYs4P5wvWgklAA77pjL7TYVdjbb1h1ra0UfbxU4zPeD
	FY0xM2XDKh/3E7d8/lDgBcG+JezB0QoGcBESNJvrTzE/Spy3OC751Ty7NvREAijWI//BuCN3D0e
	nIjF8pmmx3c+ZKOfZTiovMQ92LxXMgZxyAkzyUGAkvzWyygzo4cbvWGh1HbOaBZatbf2VgCLTxS
	HtNWN2teSWEwUK/D47+i3MDl1zfIbc+RNOydRcd3W88cmPV1DEpYgjNWrceap06yx/PN/qLRdZ1
	tNMTHXKxjNQ7/MJPzpAGTyGoaqmNYuRXOO/0XCveY81d7rnXHxLMTbXZnKYHENwWGwkEIAy8c2S
	vbGyfTDhgOm7TTV7/HWrFc6bHhm0972XykV3tdl+B8UhblQecC4qiYDDYTBykSNlRbF25vMOqeQ
	LkWmAlg+GRKyGkxB+vKSsEeEHWlOBVzCK0M/e47LAdxNFk4NGmWVvUJs3lBzjYUya+NSsV7Kv86
	52TCvBbugD/vfzbSM8zg2PtCr/XyGlmGiuPEh/xNoPWp5P1k2Swxg28YEBfOBDpC9fGAgM1mnY0
	+947sCoihCUA==
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr8533113a91.40.1796620348168;
        Sun, 06 Dec 2026 21:12:28 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm6507188a91.2.2026.12.06.21.12.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:12:27 -0800 (PST)
Message-ID: <1fd5f6e4-f065-4bce-a6bd-9e8a5c2cee38@gmail.com>
Date: Sun, 6 Dec 2026 21:12:22 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next] ppp: remove BSD-Compress support
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Qingfang Deng <qingfang.deng@linux.dev>,
 Russell King <linux@armlinux.org.uk>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Geert Uytterhoeven <geert@linux-m68k.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 "David S. Miller" <davem@davemloft.net>,
 Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Alexander Sverdlin <alexander.sverdlin@siemens.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "Borislav Petkov (AMD)" <bp@alien8.de>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Ryota Sakamoto <sakamo.ryota@gmail.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Paolo Pisati <p.pisati@gmail.com>, Kir Chou <note351@hotmail.com>,
 Jan Kara <jack@suse.cz>, "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 Catalin Iacob <iacobcatalin@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jes Sorensen <jes@trained-monkey.org>,
 Mingyu Wang <25181214217@stu.xidian.edu.cn>,
 Carlos Bilbao <carlos.bilbao@kernel.org>,
 David Christensen <drc@linux.ibm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Niklas Schnelle <schnelle@linux.ibm.com>, Mete Durlu <meted@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, Sabrina Dubroca <sd@queasysnail.net>,
 Julian Braha <julianbraha@gmail.com>, Breno Leitao <leitao@debian.org>,
 Taegu Ha <hataegu0826@gmail.com>, Norbert Szetei <norbert@doyensec.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>,
 Julius Bairaktaris <julius@bairaktaris.de>, Roman Smirnov
 <r.smirnov@omp.ru>, Sergey Shtylyov <s.shtylyov@omp.ru>,
 Linux Verification Center <lvc-project@linuxtesting.org>
References: <20261028063452.25812-1-qingfang.deng@linux.dev>
 <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Language: en-US
In-Reply-To: <2247acb7-8f74-4e1f-83e9-ad5707808011@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/6/26 21:03, Ethan Nelson-Moore wrote:
> If you fix that (just replace it with "Deflate compression or MPPE 
> encryption"):
> Reviewed-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

On second thought, that's confusing (MPPE uses the compressor framework, 
but adding it makes the sentence seem wrong). Just remove the list of 
compressors.

Ethan
