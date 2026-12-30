Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593740;
	b=UtUeJokrxVPCbBY0z7SWOAqH5GRiz8n893KQ+t9jLN07LRGH4qs0zhOeqXjsumVTOMdW
	 aGjzcJ2MHJnUIsMTvIn8XvQWPwvnLrSVsXv9Jvdj15hvxG7Tc5MPuzTlSqdwlzgFmu5UF
	 258arpl73QfU+SiMR5iEFlC/o87POgWg4RvnwtrYzUTzBT2bg0ToEyrQpVNxatlZW9PEO
	 MJKFp2roB1YJ4+c3gNLcRCyCgNoHp2rSrWXtG4Osv3828tudL7gxDWCdK5iwG/dukww0c
	 S3rNzMhgie2UaArGzedZrEfOdmQCED4suxS7q3rLBwcLA2aiu0CPpuMXSRjUqFX0/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hRK0d29fc6Fo6VbYi3hMX/kti40oOTJl/Je7BZC4iCo=;
	b=ynQBvbAHOaK6aDkOPiAbOvQFxk0fiLGKJk+rbMDgkEAob6tBT+bq7nlpakDpz8iFrvpM
	 zM9JlE1uf+gPSsAUWWKNswYWO9wQsO5Tn0uj1axIcP8jin9WBlW399BpChrQanNGRq6vM
	 5T3Ve6E+1szsrfcnPcDBn6aLE+fYkirIXnu/TE5IZhljSt39JEJIT2IpU2JHtQ+Nljoby
	 lcl5RabuoX2LgJ7NdyY+RPs3M/j38++ms9XO3X2jvu4LywY3JE3TJjME9Kaiq4tNqeyTh
	 o3gP14x2ONh3h4x2Mx+HgkTwZ9A16rLSNY4gdw2op1EEgFT4ZpgAfNxYQYnwKMPMnLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXjs++Jz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6243606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXjs++Jz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3771F000DA;
	Wed, 30 Dec 2026 01:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593740;
	bh=hRK0d29fc6Fo6VbYi3hMX/kti40oOTJl/Je7BZC4iCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bXjs++JzSWMIx0XXjhSfxLoVfi+yg4y0DBZyBAQd+zjk1xjx9HhCWU9kc+hPrbUuW
	 1BKlJh+ZHzGLK64dVQ4nI/xOqzhKn95KS3XBOhusb2I4s6b2W2Z/9MEetWjWKERd20
	 8QS9wSBAIyPQmkymUNp/OpeqjPgdhH9O0LZdPY6AkzITvA0DVEMt5xhVorwhmle7kZ
	 dvYA3Bb3CZhB7+s4v6pnYhtEAPGKOsdSGUc4a/WdlFnPkn5ux7ip0sQppYTY3W9WTF
	 jdDpIyPfF2BAHRLWb11R+317YzJje7Q2V2wOWLYYgkFXdYSit786RQhOOs2I/xcpsn
	 WiRTN0sfGdU4g==
From: Sasha Levin <sashal@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	razor@blackwall.org,
	leon@kernel.org,
	hangbin.liu@linux.dev,
	steffen.klassert@secunet.com,
	cratiu@nvidia.com,
	jianbol@nvidia.com,
	tariqt@nvidia.com,
	jarod@redhat.com,
	acassen@corp.free.fr,
	manbing3@gmail.com,
	pointerliu@126.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH net 3/6] bonding: use an exact test for a nested bond in bond_ipsec_add_sa()
Date: Tue, 29 Dec 2026 20:22:17 -0500
Message-ID: <20261230012217.1659854-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179849278363.2435140.735574478257313885@kernel.org>
References: <20261225031758.2043429-3-sashal@kernel.org> <179849278363.2435140.735574478257313885@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

> Should this be the following instead?
>
> Fixes: b121693381b1 ("bonding: disallow setting nested bonding + ipsec offload")

Yes, that's the commit that added the check. I picked the wrong one.

Fixes: b121693381b1 ("bonding: disallow setting nested bonding + ipsec offload")

-- 
Thanks,
Sasha
