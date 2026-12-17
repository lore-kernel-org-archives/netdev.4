Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477689;
	b=KEyVxj4gdR8fWEoXhY26dzIijIaFbpwb3FOhncm+T79KPCHDqXr81MFXFznJZQahvRtP
	 qIlBv/r62mFyN5sollqhBt8KZRffnUCTNW0Qo7p+lHsEnkPYZ04aU6A+ZsItnuLM8pXVB
	 ehZrDTMU1NAujSYOBrKtx3o/BYTSyio/LJBKnVZZpAYyAh24MgIXRPimQw72K8/EOynLm
	 pxd6snXDlOPN3yad5yxneo+z+qSKxTUqk24B/3DFJKMslRa/rUKj1IhhNqleMcdEIQCNH
	 +8BoIDhwi0Q1wIUWQH0PVGAqNL1XwgaoQdOAXHOdloReW0gxcz3agC4B1gOC5RlqMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477689;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=oPh+DULM9lW8UPN6/pGt65kG8uJ8BI4SeZ+TJzXbcGc=;
	b=m+99/As/WbGvIJXqKO50Am7eHyHW/Ok1E8guD35fx0S7kUxwX8co+jwnypzZMNDjMbb6
	 X/jAC1p0jra/ZhOS1CWgVZJq+0cC0WfVeJcHdVUo+n+bHuFYlSMSxkXJShLCspUWSG9Lc
	 6TDfjdUpXLo0qjTVTvGpBF9Qb/4N/rBTUWiCG5fbRTHLUEPsuOIvk6asLqOn/nDrWipJs
	 +jmz7oJscaNG0IxnwRj0hFyrYZCseGmsnFY9dNQN25k0owc4/YcNzR+kF1DJETwMq3aHe
	 ylycdPwW9t4Y2cI4RWCfoJPk/FqALDOFIkR69IQxuUgvgToy2VcJdNI+wrLZvdg+cDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=K4rUC4ng;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29083606A339
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29083606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=K4rUC4ng
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797477686;
	bh=oPh+DULM9lW8UPN6/pGt65kG8uJ8BI4SeZ+TJzXbcGc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K4rUC4ngQCheQBApS4U21ib6qOVQPJAZ+klTzurL01wdmL37/gMN0VgkwjrcRilGG
	 cgXOIJxAO8erfhiSWQG7pSXSiuADtBwCH+kmEzNPhtZZAGMVlJqQajqHd5ky3lgNOJ
	 js+aozlUJXquXjxOGmpL97hTEI7iiO5oy6XyNIt8ytcpPmE3eQU4LKULdwWcH0ubLX
	 9OuXw7ThRjGh3g9mP9dUeTHY2MouCmBa8GeqwbHuGRWXyQ7R+Z5DX0ElmKoJqS/y9H
	 SitK0WFOddm4EQOrtLN82aXMFRw9lf9vsTmCKAQoQX3kD6fehERLoOlnEngYatx69R
	 tS9J735pFb5aA==
Received: from [192.168.72.161] (210-10-213-150.per.static-ipl.aapt.com.au [210.10.213.150])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id AD30C61291;
	Thu, 17 Dec 2026 11:21:26 +0800 (AWST)
Message-ID: <9847f92b3eb16bc6c276aaca9ac6c522b8048f53.camel@codeconstruct.com.au>
Subject: Re: [PATCH net 4/6] net: mctp: serial: handle tx backpressure
 without failing the frame
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 11:21:26 +0800
In-Reply-To: <20261216183007.55-5-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
	 <20261216183007.55-5-ndokutovich@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Nikolai,

> tty->ops->write() returning 0 means the tty has no room right now, not
> that the frame failed. Treating it as an error puts the state machine
> in STATE_ERR and stops the netdev queue permanently. Preserve the state
> and partial progress on a zero-length write and let the write_wakeup
> callback retry the work item.
>=20
> The escaped-byte path folds the byte into the FCS before calling
> write_chunk(). Once a zero-length write is retried, that would fold the
> byte into the FCS again on every retry. Update the FCS only after some
> part of the two-byte escape sequence has been accepted; STATE_ESCAPE
> then owns the remaining byte.

Looks good, thanks!

Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>

Cheers,


Jeremy
