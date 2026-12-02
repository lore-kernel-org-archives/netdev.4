Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226540;
	b=QuPqoSjNswsAkdSy18JB88BUFVDoDbQXfkchNDCZGjdTFQnvVQY4md9wwuTs3HFF0QjU
	 Muhms47qoWMclcklU6Ttq2ngvpWRZXARepsOKFzmE+usU9fOn81rg6EbWKbwVAfWh+iMS
	 d+FYG/H+LkXe6sSjLg7QNWYH+XhusHIGsQV8+WxipQ2xZuEcxTCnbPk64hrOG4QumkH9n
	 DfV0831gL9/DE1KWAkD8K81miKofbl8VhT2d1wk8RUh/KjfDQMDqeCux5/Vj4Qgsro6AU
	 0fwEZ0zVCq7Nu9r+/Ba8peDmDY+cYNkalX9k1hy2RbpwSDl9wA3Gx3HHf1WUwazTLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
	b=WzDzXstYeHGUHpBZw+yzaBg1Oqcugzb/QqkcUx5ZyrsZa35scFCmVKTL4NDlgt6ECWYF
	 ZJ3i2XUE2AtKPBbGche8NVuar6g8RjcZk02+50DoYjTd0Nx1v1OH0Ud6pGzI087FJKIae
	 lMqh/9iiVdYP29O1RbNfga/R9b8KRcMQfvgyqHL+3A74KSdrJ0LTtX480C70vuwaJoRQk
	 zdqMePlawScwzXwgpTZ/FWegi1G5uXSSvg9JqTOocJcGUD7uGLuLp+aLvSd7CUxPBy1Hw
	 4UIUmpC5pdb86SsvGaExCKaY6zFTOvrT2UBhJkqnLS0LoyQ1iuNy7b1uBCljpvWJ3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JmaWZGUc;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A023606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 15:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A023606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JmaWZGUc
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92116a3ef3cso147946116d6.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 07:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796226539; x=1796831339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
        b=JmaWZGUcAoJzBSxEC8JQ/go3sh2Tn4oPiJF+ZAYnZQ9aWor38oU6uo4Gd5QnlB37YE
         UEBe33Pn8Y8/LusCfcsLaINQRg0ECExvrFgy/rVY3N96YyibNtlEjszR3bb0lv1uGV99
         MKn+d68NWsCcYN6ecS2x6A3UpgCTmXMYKaMlKDAd6pWrI3kVaPvP34m7XX0cq0nNXc+M
         y7zzhG8AnDnyKFhoP4OuH28VKe0euCh010RI7Wdb5gS6G6SFyqyOGkhrvGtj6PUZTT6S
         gosjIT1RjhRmAlCDrtJWznJ9N8NpdFlcr7kBoYOBRm5jlaj/jakBPHdbdm5esIQszFmH
         5EAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226539; x=1796831339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y4EOOkVBWCitv/6EJ1dkAjm2wyqqcD3CznJmOhNxdqE=;
        b=JenudnQsdRPmgvC16Pn1MKytGwBg9B8HvVWefmk6H6wBbn1uQeqzazMxhDW81SSTq9
         m80DoyxGF/RICLLWCdtTMJ2EQD9k+JmuSu0MKyBVpEg/hxov3a3udN4C2b3eCu5LdDHP
         0Y2WafC2HkmASP/PsQvHy2kENLRM9hIRLKw1KbPr9YgkcqXi0yDldXWLwkJfmyteWMHH
         AHmwiO+oJLbabqyCKsMimFIg68GZ2shKYY5j3WamiFrW2mXBDW39xYk5261oJBdJKztq
         HPymdma4zMuxL0fz/a3ef/PNkzm3oIBscZ18vnkGBcAKFc2B3xSbJrydIMtOSq2O1dga
         KpIA==
X-Forwarded-Encrypted: i=1; AL+hErEV8AcmEzcOy4FkH7FcYPFRSBUAsqlZuKY3OTsRGI6d2By1Yu01aWQiDZ3LZuoWbCbVFJmoyjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9al24YzdVdq0xzJC3k3skueWNFD4PoXYJdnonVQNg1Vzi7Lhja
	C6kb6FurMDMPErTGKexjr+++8gzZfRxYpVS9Jovtnnc9yHfiKgxYEK7Yn2oYxXNawEw=
X-Gm-Gg: AZFdTZe598n3kTaPtQpQ5BvS53MrP8ajQjqSYYbaZ6QIGoCgb9hpyiWng4pH5/+F981
	Tjph0soUK4Ff7T2w7+XChVzc87t0HYKyOLyZ0Y4iPT1rNz/lC+LVXCtwgSALpj98G/elwA/nEYh
	ru3oaKtfsHqpqsxu72PjdCUGaS85BCVqpS/79SvO/St65WAw4/5Yn8uH3bVag3bR8pRWfcf+Clg
	WpryztZulGdWPfdRMIXoc0ZZHHri0iX928KoBUbv8sUVguDR9sPKz72MuCoAYx3eaobDge4BNOA
	Cn5jzAOSuDPS2sHGeLIw7fDLXXmM6KkVsJu3pVapg038AVRFoFLP5wFaNvClNbbVaBMeJm4nsY7
	P37TjPUYnsB2kXiyTrw1GqVdw1zzTVlTDk4+//SJNVlj6rFR5IxDcivNyytctDe/VJALC74f+rS
	CHwhchsDtQdmo7+VscIElqoNpSNWmoD16hcEpl47Keuf8zYfVvNq0+mF6mvy6gbLxG6zJhIlauB
	g0LPltb4i/uFvKuVlxGgxwtx076K8LMn/NzCrRceePo00Ne/8NblC97PdblG8rwDEOAHZ5fBN2G
	HYJ9dVAMCM4I1/0NP1Fu3WYl1XhM49a8PM1+glFJHuWIar8VyvQjDpLdGwwig3oGfm3Rcizqthf
	d
X-Received: by 2002:a05:6214:2b9b:b0:921:7c97:3f9d with SMTP id 6a1803df08f44-9217c974c0dmr442496426d6.15.1796226539122;
        Wed, 02 Dec 2026 07:48:59 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm351960416d6.39.2026.12.02.07.48.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 07:48:58 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: cap ADD LINK v2 rkeys to the receive limit
Date: Wed,  2 Dec 2026 10:48:57 -0500
Message-ID: <20261202154857.41011-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1d42a8f1-bab2-47be-9a70-4ae63b9d7f8b@linux.ibm.com>
References: <20261128191730.30196-1-bugs@stellman-greene.com> <d4a8844e-9c1c-48c9-969c-f03696ace29a@linux.ibm.com> <20261201213155.65668-1-bugs@stellman-greene.com> <aw903Y4iowWYuz9G@linux.alibaba.com> <1d42a8f1-bab2-47be-9a70-4ae63b9d7f8b@linux.ibm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 02, 2026 at 12:28:34PM +0530, Mahanta Jambigi wrote:
> So please drop the bound, Andrew.

Will do. Thanks, Dust and Mahanta, for working through it with me. I'm
dropping this patch.

Andrew
