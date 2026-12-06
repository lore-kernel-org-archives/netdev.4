Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590881;
	b=yF2/jxJRoYZLh3Wml3RMXpmHztr/9Xxorm/6PYfh1BLstKugd6ss4r8uSe5u1/gngTNV
	 W3cejcQlMM9gX9IoXhKZbAkxJcoTFI0+xe9roBmb76xdSU5b6phcuc2SvecNhlIbhmxdi
	 4S622Oj6M1fmyxFlY460zSeLBxBFxMdJoqTFOTsCqnqo4DIBTr8OS27mBtPjJ8Y5cHssQ
	 PQxZ/ZqnlI/F8mchWhxhGu9FgX8NLkKnPPn0t6yEJmEoJ52A1S1fdtFEfYZ/nEos1ERPD
	 35jiKHyYTQJ51U9SRpzneXGyRuUPiVCLv5DczPa01aVbKIWdJhb//An68yQ/WxW8BDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
	b=BRA33gdOJkl2+nUExC5sYtUSikOy9c0FZ2uG5FYo7olYuayWY1KXyDFq72i4gPnTi6Uy
	 nZ/JmUO2CV4AI6gVjlinTXA1WwImHAiVzVFhH9h9K0IqFS9oNechzbJEInrlY+GI75ei1
	 SpYH0LNzk3Vt9Se7Cx/7ssKrXVOo4pk8nGPmtt9fa5T0qpjZICssKWNX9Ear9aXLg/6jI
	 N8hgIBAp4lEumlKTB2z3EnexZRpseqV/MCLaRlPVbhd6wBUVhpY60lHsCzMSFtjTTIqpm
	 3FkxTv3gU4CN7Gh3ryvq9gmdYD/Su+p5JOjBaogbAaE2CF/nY7t+Q9a02cZAc6jYESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FF9606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=wzXzDwFB
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f11330e550so15916845ad.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590880; x=1797195680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=wzXzDwFBs2QyWfssiQrdEJHcIbJaUeHUF6UtYp9nFcHF/gz0te5pFR+GHBuR2pSgyz
         5uSr0EkV0CdRDbZRuKPwaZZjN93jKo8YOHB4qV+ydhED2MsTQnEEoJptPdPsUi7FYiQx
         RFswcXjQJ1nQKbe8GAttYozLmDie4SZVCcyOIRImj3mFr6JR5AM3Yyr9ORnX9UauJGk2
         ZcI4ezqGBoii2sy8BDEiSp5YYSUfaQc0Iizjvd3rJRiYZk6dEc/FQdQS2jZh4ornlXa0
         HGYACswEyp796YtnKUtlkdeBL5EE5CiC9gkUCh1VP9vDJBuW6NPh95ynTH3Apg2GpoPo
         ZWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590880; x=1797195680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fyawt/oK04EwobtKDF9rHOz9guQpn6j6N8NX2h15dp0=;
        b=YmVtANkA+YKsJdyft4nzipNp1F9OI0zs3P32KmWWnTx3+JDI9D70Ol0bZX1i5VjypE
         na4I8OQ7NPJIJLGI9nWLKoP2t5y/9h7SU6nb/M8z0RwfawApA14Dn70pHxIuQHkeMvXV
         BfEpi3Y10OptlLgVCLzfkh/wxKnTwy628EfhQy+ZDG5oAeEVPhE1YQUlEtDsYl1RVfYr
         kC+fKlCp29Z/eMRWUVZz5BDqzmWu07YHOlMjxDP8LC2NZo3CY4YzoqOy9aLWFWgvS7wm
         nyEjvSku11SmQKJIrK4rWtlaTlryHMA72FdNyzPnPINdDchiz9p3+A60EqdG3jkZ1eG8
         LxyA==
X-Forwarded-Encrypted: i=1; AL+hErELH0H1ZOOmSUKf1xPKixs7pUdDt82mqQSS/sE0UO3CJYLOI8r4wCNwx9tR3dD8odwbqVDh7Io=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSKyWHevBpqlsIC2u0BlOJcMns/Wn5uJCmg8lxgX5qSexrBmja
	8KfyjOWDq/m7GhKn7biffmweq0EABLq+UPUpUea/KXay6wx2GmXtFa3isnR1cZPW7vBXuWBg+Nf
	n/1ZapoH50z6osF/vOCuWseIxPDDElk9+CatK
X-Gm-Gg: AZFdTZcrzWPu2LSx/MjnqziLXbPZYt1ZphPsaSjaERxfcHeFFK/HT8fVetXEo1wduPF
	v/OyEul9qldXyWyhlrvMhrK9UtTk0b6Tw/x+h+KraEJbDC/Zjgitt7Y6P7sspxd6Nh8IWRtz5DX
	guGl4j+bICn3p0iMoycMdyy/nwNezyOP2cwkVU8vlXQPG2xmkVza4Klpm/yuPxQe+TIIE4MLSxN
	v7L2D4wXrqzTEnet/Uyl+HX1luaCbmjz5AJM+eiH9iGJY1npdDz+UJpBPQwTItLHVFA1ZhDt7aZ
	2am9be3WNCnSwyLFEw7xDb7LhloRlpZoc05OZK9xzdus6gGCuNbuifdGSuniyLO3nZ+jlSFnqDA
	Q7SSyXZ4B+QDdfeW7hWiPl8SIiRG9FReMuYSQa7w=
X-Received: by 2002:a17:90b:4a92:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b5e06bd158mr8339121a91.41.1796590880363;
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61664813dsm2162576a91.2.2026.12.06.13.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:01:20 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 907803401BB;
	Sun,  6 Dec 2026 13:00:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] ipv6: Use the selected nexthop for source address selection
Date: Sun,  6 Dec 2026 21:00:48 +0000
Message-ID: <20261206210048.1022567-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643104797.3146.10807230740872201020@kernel.org>
References: <179643104797.3146.10807230740872201020@kernel.org>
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

> Should the new branch skip routes that have RTF_LOCAL or RTF_ANYCAST in
> f6i->fib6_flags?

Yes. Will fix in a v3. Same objection raised by both bots, only responding
here.
