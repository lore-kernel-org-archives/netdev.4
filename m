Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428231;
	b=hLanHnqXOulj6Pl73mv4W3As+wPv0NuZka1PN353Z2/QZW2mOn7ijDlmWwHpkX9Qiz9/
	 aoH/fiW07AQdZkbwlNUIIkgWYQR19MtGaYwf7o2sgCp4enGl3hIIb1KB3AI1cJ93LOSF3
	 RneopxOAxAfshQrSH/4OFqSc2Z6QToG9mFrc0L0r7gzswrNLXZJ06e4lbt4F5Sc3wpMo0
	 pnwVqLStfBBolJ5rghw/Lqvm+9rXDnEdbGYbBkSQfbOAiFSAkrZ1iiqkSsdwRiqULxAWA
	 yHQNzEUyjWSNZ0B1/PryJfYXy5l+fBnRoGsLAKH73CufswGhywOEvKdMuvOup5F1vew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428231;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YW2iPZmr1sM3NdggGlTw5FKWQ8f1tT37Y6iqkFchWHQ=;
	b=GncndcYunltQsKk0gvHG/QVKWc5sVfIMpENmorLJwXlZHwjR1lwKWc0BgRq5XIlLqwkC
	 yCTxLwHvKjGeyLG+lQVem+ZdFBKQ7cjswOSLc16icgITq8tcCkYtA/F7TBBmGalUBHWzm
	 KJgDDZz/9SdFN0b7jWhIuByaL0es4yRXXSZ8nZUW2dUyHOsIwdDsYPNKJ4HXwEpwG5HAw
	 JuX8wUeXARedtEZdyut4XjJGFHqzaN3aqufK2uX+S5W0GgkSQkBvGGNmS6UxDpHlYwof5
	 HuL0m2l7UltZbmld8Yumlqf453gIkljs6vBLC0Qpn5uyrenSedD5EzYbMRu4fFJPMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=RnCfyj9t;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326E5606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 326E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=RnCfyj9t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=YW2iPZmr1sM3NdggGlTw5FKWQ8f1tT37Y6iqkFchWHQ=; b=RnCfyj9tq27oL3U0ngwoyjwr4N
	5mVh2zYW5Ml6e0Th/Tr6mNk+yyGokeFFnkDfeFtxSgg4UGkLm9J7ADcOf9u787lTqiYv9roBPManQ
	C72vp+Cizifl4/YyK8c4CPsBBtqCdqOLwHHkjYVy3lFDYg0Xjo/ZUQrxWufAavzpBk0U=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdpBs-005UvZ-Cx; Wed, 16 Dec 2026 14:37:08 +0100
Date: Wed, 16 Dec 2026 14:37:08 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Uphold Justice <justiceupholdyqm@gmail.com>
Cc: Luke Howard <lukeh@padl.com>, netdev@vger.kernel.org
Subject: Re: mv88e6xxx: ATU devlink region snapshot can write past its table
 (code-level, no hardware test)
Message-ID: <3e1c7cea-10a1-4018-b6e4-7e96ed04999a@lunn.ch>
References: <CA+TLk-61DEen-uLmZv4em9-AGUsBpvf80cuQw8ani6pxcCmvrg@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+TLk-61DEen-uLmZv4em9-AGUsBpvf80cuQw8ani6pxcCmvrg@mail.gmail.com>

> Andrew: understood that a report without a patch tends to be ignored.
> If Luke's patch is still queued, I am happy to test or refresh it
> against current net-next at the code level; I do not have the
> hardware for a runtime test.

Lukes patch is no longer being considered for merging. We only look at
patches for maybe a week.

Please work with Luke to repost the patch.

       Andrew
