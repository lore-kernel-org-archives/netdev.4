Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654680;
	b=tNOzhNvmGSn3Z4AsaKdW6bNN9o7mBiTGt/eaVIqcnF979bC7Z8xM7R7zJBo5hFnEosLI
	 wQDe+E+Ws8fZCI+DEuwzOQ7JBngrohNPEhRCiJxDqfslS9/dK063vsfgye/zxKcgeZmwj
	 DBDfQby7wzfO8GM9aqWiaDxUxIzFZcpZVZm8gFoZTXk2+/0q8brDxnh3cjwoJ/FWmf1BU
	 BC4w774tgqNSLlf/Y3VJxSZaZGGNR8gzXhLhQzISRAxECxOV+WNr3NLKz8uxt9SK0L9T4
	 Z9xe+niLcd8LkRrRiddhTfz9gjVyaV38EhurzsLNhvU1DS55K+/0mzqnrXlLAVRpssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654680;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uCwA3sp9OL2PUafCuBPrJv3AXNuF6lgG61Ts8R2GfZs=;
	b=NLaFva7qrCWZy72//6u+uR2jcCrcdCiErEZqBRO3nuOhV0GGtItTQAOTL8dN0gXJyr6t
	 Hzcb8d7T7QgZ2qmzY3md81wApo2CnYebDeBENAjK/UF0UYgBk6PnA8YgroQcXdWRYZO3M
	 hVYRMgscxhQ7PisPayQlpWX8g0Sum4PbE922J14N2IonQRaejMZMyUlzn5M12xI/0kEH/
	 zwau9k8M7YVd2zHhBKFIL4iJIpKfKXnTm08A9mfFjY3o73817IjsI897PThlyjuc7Djzp
	 oHP/0g3S8PeJjvm52d2zeO2USE3cndg6HgRz52jeZ7rjd5u5nfZ9peL7AryQLxGToyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccgjgpks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B320606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccgjgpks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AA81F000CE;
	Wed, 30 Dec 2026 18:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654680;
	bh=uCwA3sp9OL2PUafCuBPrJv3AXNuF6lgG61Ts8R2GfZs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ccgjgpks257qthMRGUhGU8tRpzAUAQuactRvJcbTPou/lFdXQiBWx7iHQDfw0E/FD
	 jSfbA6fIJsY3HzTKJD82VxZg85+tQ+a6zxv7uNweTNZ+j7p3jNonZdpr7nYhyyXUza
	 +975uJPYS7Fs0OV6xHxsis+4M2alJZ4gqKOz77hU98mrOrF0BMaKiJDyO0ER0/cG9s
	 Wo+Wz1rVTc0tnjXTeHd4AHbmMyu6TAJQS7tB5Xw4UnCgLm6C8TZoFqQ68L8durbSTK
	 GvHKD5ErcP+Asqwy1qcbEAXHAiBo2VYIbuAAsZjcxPEcBDD2hkfb7iakgnvxoMiCAh
	 CZdKbnFIMYROQ==
Date: Wed, 30 Dec 2026 10:17:59 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Roi Levi <roeilev321_@outlook.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net] ethernet: enc28j60: fix overwrite of ETXND before
 retransmit during late collision
Message-ID: <20261230101759.4050f468@kernel.org>
In-Reply-To: <LV4PPF63A47B47A5E7466FD10429E73B96CDD27A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
References: <LV4PPF63A47B47A5E7466FD10429E73B96CDD27A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 16:47:09 +0200 Roi Levi wrote:
> In enc28j60_irq(), in case of an EIR_TXERIF, the error handler attempts to
> retransmit if the reason for abortion of the packet was late collision.

Please repost with a:
 - Fixes tag
 - Appropriate CC list of people who know this HW
 - The questions series info bot requested added to the commit msg
-- 
pw-bot: cr
