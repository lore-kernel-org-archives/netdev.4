Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495857;
	b=JV0RvfL85gsKpQg8+lDDUM2BMsMr3mQw3YO3dIomFFUGYZ12ttFfyHs2xlcM+KNeNaMU
	 cB0W4Kwnrjsz8CChaujM2g7ocJQO2tg3WqDaEVY5WUgzN+reGU4ROR+5ifzTLlp2rlQpn
	 mzBcwnVmtD+rFL7EZOTqWYL12bopouhGjTUm8JMCRcqxgvs3lfNfZq9E/ZwSu42CUpcBN
	 oTTG6zQP0OrVAFBinmjnhoJnLB9VdoDDsChM9+ML5HjJX/+C3kosoSBd375dwX9SW9yxC
	 DDy63gKLrLeA2pNkk04fLdC3aj7KWmYshy68TnKzUQ4wJoCI8s29nACh9ZJ4UnbJRzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495857;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0SpJjFJf2QsE0itPcFf56+FIBDcO/1Z38SOZFHRTY+I=;
	b=DWaHcSO/AILliticltYphxGhvDbrvOV+HaK718znKoG7SPhhn7wH8NIi833MOfgtG3RQ
	 tv2Gv1OOf+fHOHzLH2r51X0D7zq6OqTSX5DytlINmBdy6VQ3ZLLjz48A8rebu41619PuQ
	 y0nUldOzWYjLRkNtHEtjfiRUtAUCHCWXOhBBBsQrvshpizhKxKHQWfinAqqLbwkxyzGBQ
	 NA17LcmF81uMjshluz+MgcAphGvxX/WaIy+ODE0yl6nEKsoEu0LWfMQ9yNU0KXFaDeyoL
	 EiIqVgIzOQ7DkDbld0qbA+ZNscN5+g8XZ/QAWO7cWalOMDB9+wSyFQ1W0ifw9MAMfVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6Fg0Xkw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634BF606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6Fg0Xkw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C2A1F000D9;
	Mon, 28 Dec 2026 22:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798495857;
	bh=0SpJjFJf2QsE0itPcFf56+FIBDcO/1Z38SOZFHRTY+I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N6Fg0XkwbwuLqFNT2041iNnbwYxk32cel/rlNw6K6yXtS5x5eec2NMzACPOIjAWzc
	 ZRho5EvuYWW3xQkFZpF1cqqdy5EJCMYxQ5rkL4vHI1jK0JS+6474B65ts7szgQWgjN
	 +HLjdrNprHS01IqLnpgJj1ABSxkt694PG6mB3LMY11vzMPcE/XHY8awaupiCNwKkMW
	 MFuYulLylM/MBbFsnCAT9ZWULaNq24x6rRgTmbxOws65RyvIG4FaGwGxuUfsaUHrkc
	 wRMEOsjBCsIfu5cCSLzZeM8kaYvDs3dNWGC2tzROyIvxJZnGxBgwumn69IotCg7j3d
	 6DhAZKyYtoUDg==
Date: Mon, 28 Dec 2026 14:10:55 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Carlos Bienvenido =?UTF-8?B?R2FyY8OtYSBEw61heg==?= <cbgarcia@suvoz.es>
Cc: netdev@vger.kernel.org, rmody@marvell.com, GR-Linux-NIC-Dev@marvell.com
Subject: Re: [REPORT] bnx2: BCM5709 hardware TSO causes heavy TX loss on 7.0
 kernel, OK on 6.8
Message-ID: <20261228141055.6f784cb7@kernel.org>
In-Reply-To: <CAE4qBq0=XaGQVEyVHx1Yr0pMfSATa6UFoUpUnpH3sqJxhzSpYw@mail.gmail.com>
References: <CAE4qBq0=XaGQVEyVHx1Yr0pMfSATa6UFoUpUnpH3sqJxhzSpYw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sun, 27 Dec 2026 12:01:46 +0100 Carlos Bienvenido Garc=C3=ADa D=C3=ADaz =
wrote:
> Hi,
>=20
> (Resend as plain text. The first copy was rejected by netdev for
> containing an HTML part. Apologies to the maintainers for the
> duplicate.)
>=20
> On a 7.0-based kernel, hardware TSO on a BCM5709 (bnx2) almost
> stops bulk TCP transmit. The same machine works fine on 6.8. The
> receive path is not affected. Turning off TSO alone (GSO still on)
> fixes it.
>=20
> Note: this is the Proxmox VE kernel 7.0.14-36-pve (Ubuntu-based),
> not a mainline build. I have not tested mainline yet, and can do so
> if that helps.

Yes, please. It's unlikely to be a driver change, the driver hasn't
changed much. The core OTOH had quite a lot of changes so let's confirm
the problem is still there upstream before we dig in.
