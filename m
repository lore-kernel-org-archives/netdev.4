Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113471;
	b=48k0CqkWKkNEUHXuoHiOGaoMxF59jwtE7Z2XK2RTDrnJSH5TrJ7mMz/vyH9SkGNroRDc
	 Z0cud4hlvXEjV2LQXYMsbJVWzdIbxoNxNsN39UG9dg/q0vnrFnY3JRAV5y3eaLnVNVX6c
	 qZVT8yU0Vp865OERxhbIxXTLBwcAcsSd2SRuqwpJE9KJk6bsGCRdzMPtOAApt0S0hxfr7
	 vaiGrMPEO2stw5wqovDLTgC1smgoIvCz/cuCzaN6bQ+lWG0u96OGXXYta3cwQW0TH8wGI
	 aiNjb2KeaVZ+z+gWAmSUCbz7JhhgU4X+VALGuX06PLr3SX1PBKIntGkKYTH5GQrWucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOBpEKCq5S1uD+nz6XuqRgcxVTmJdFEEhCMdxASK9Wk=;
	b=y6rRsIyKHmci/hg0d64KnmC+2Vj6EVqTN4feosOHflOTgjEAjkIFUeV/uGiTiegem+Ho
	 SgZPXFOXnOiYPMMJiwTh15hNiUIedDsOoK2yLYR6MFKm1tlfQgUEFIY4XVwpkBQPUr8SC
	 P5ZBAQqd7jqMGAt1DaSZI9iTycT1oOHqqChJQJwM/HrpzQNrbCpUe6vVPrm583JNHggl6
	 79F1OYQWQCE/tcAGe2y0zt04UTXDOfMlhdJSnQR7b14VSnWSipzz73kXA3M7iazPiBx8g
	 TqzqvQ5R8OTQ9+e6neShQUnuExzpgodbNiUklqfxHbGX2IhMpLEX0ijen/UYlysmOdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW19fIiQ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB64E606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 11:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB64E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW19fIiQ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d01d7e090so2032108eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 03:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113470; x=1798718270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOBpEKCq5S1uD+nz6XuqRgcxVTmJdFEEhCMdxASK9Wk=;
        b=aW19fIiQG14vqknpJkN8prQYfPN+YGEphK4r6A66wr5MmzpjAzWgPTrGoBl5GF4sT0
         z5Z//wXWn/2GzYmtGEE6A1CrvzEHBUKx2hTe/GJnWXmt8pCMt4hcT1bkIl4qH+7kAqxL
         l8+e8J1G3SrvKEGYPnFPh/7UFf5jIYgj4R9DTWsZRs14O3XZ0junhGU6vqCtQm1keUJU
         nc1b15jjatfwplbFH6YLe901M6E21VktO8htLTDOhDo1Cj/zWzh+pDCpMiLj32O/9o5a
         Quh4vyuUAunwC0BlrmNk0oj9PozoMcMu6jEanhVp76iHMncKls8UTvXUFzpL0xZ5Tngh
         g1wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113470; x=1798718270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOBpEKCq5S1uD+nz6XuqRgcxVTmJdFEEhCMdxASK9Wk=;
        b=bmjJP95cEhMMdu5G/Kxo3/D6kRS+PPBb7KUZncxGyP3Nru+k0llLSs164rWrpiMg3/
         622fU//u/n5FNGBZTFMWtOuWA7Xj4BRaQSfSNipV6qDxCmD+lyGKnqrOs565mJBDLE1G
         kpd11PPIcjxVEKSNJgepheEEClw1DtfhRiA9AYlXBlc90t3taVkZbibWZ5Z8PWwJdJND
         zL/zn5urV+VpY0v9qiWnbazyiBHnwZf+S43mdy59lbzaTD+kQvVDs+7AISovSEYjjnxP
         NJFRqnjGpKZSVAv706h3VVTYZbzeoz+Zka+bacB6WP3VP7QuXyvzWyW51UL47qDHysJs
         IAOQ==
X-Forwarded-Encrypted: i=1; AL+hErHb67cLSyRfZkWyn0wwT0wNeoxnRi/l74x2SwlPNCMVNWUoba86DvckYPMCi2W2UcE1uBJjCyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuRGER1hbWSS2T47xsfSdbpwXt8oSqW3fGIzSkB5jP8NIVcwsz
	gewUOJtfGHtUlS18lTMTOtTkQim/7paW+SG0/Z4xGtCAcXJG+zCrA6Mh
X-Gm-Gg: AZFdTZdRq/KMStsNQ7NUWRcAHGmMszw2tdZxPsTFHe+IYzF2IwP/BgWQixavmbW9eUb
	zfQgW34lE/xRO9Bw1w241MmeOCW0xXiQRwx8bBG3UIc0iGxkUdMaXI1PJR2PGZsYAR1N0heJNUa
	8QS+cGI8rJBn7D7Jqzu3a8nDz8fVOvtXsxni8lADFDx3yI55HfOrgXuAY4aJ0Z9lreN59BhX8g6
	nbsBqOSzwNqoEASyU4SkUjmnnPriJCuv8o+l3msfTy5J0tI9faCakcJput0jB903dswjOxdebLv
	R6qzdBzZuU6cjaO+pb2vvUX8L28kuh+I3Uc8t/DPiEGqux0v8FRoyWXCe5xvwdYgtkJ2V/JVPLv
	FK9WdapXghS8iBazNdiU9gA3BbgRGshhyfBby2Y68DTmVhOyhrlVFV8fQkvMsUp8TFciLq3gbx2
	Hein54j1KhiBbmINvBMoIFb3bmAKDLJQ/rveG4LbEj/8Og/QFcwnp5qIixSN8InWKlDyqjCqA5D
	eWHfZaWTkixQZ4IDxoCExWvmrUPwaWuVDgGm/4p17/lIe3jsijyKU4x4DMM7bj72AuJgdinXZvx
	v6UaFpWBFKjLD4lE4wLL8PAdUcsoK60shjamdU0YEtANqdUZW+zJY9XU65HSdnIRP+Rw5AqJ5Pk
	=
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr13114708eec.3.1798113469898;
        Thu, 24 Dec 2026 03:57:49 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm18444839eec.29.2026.12.24.03.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:57:49 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Zong Cao <zong.carry@gmail.com>,
	Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org
Subject: Re: [PATCH net] openvswitch: check key->eth.type in execute_dec_ttl()
Date: Thu, 24 Dec 2026 19:57:44 +0800
Message-ID: <20261224115744.669978-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <179811232470.3287.200296060334842322@kernel.org>
References: <20261224113636.647440-1-zong.carry@gmail.com> <179811232470.3287.200296060334842322@kernel.org>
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

On Thu, Dec 24, 2026 at 11:38:44AM +0000, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

This issue was discovered via fuzzing of Open vSwitch datapath actions
(checking forwarded packet headers against expected TTL/hop-limit
updates), followed by code inspection of execute_dec_ttl() and
key_extract().  If a v2 is needed for any other reason, I will include
this in the commit message.

Thanks,
Zong
