Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692601;
	b=X9Ry5fP8YgMLbkcVPtLW7FJ9eXqrAXAW8GV22W/aCviTGw8NciXHht5ZMrf8BLtiIQZ2
	 cw3Z2RfwritJgg4Ldn3RmRcM0pJ1JiicuPwLiU9uRckm05CDYr9ZUp7LtqXhuedA9Vt5h
	 GvnMjBB99Re2Ww6M4r6Nfa17ttzI1lB5LOHHVZ6neI2UNh3ejizu7NV34nMcQIpNP8BnH
	 uBbfD7Kqm8R6fLJ3URJQoFnPNsWI4Py0IKwuVjwPFWX5+IDVCPRoJdG06JitckW23Ksv9
	 XFx64/LNmmVrSGh4iBHPW3o7Cn+QeZUYDliDjQwN1Hk214Uypv13JlnOXGwbQqoCkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692601;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X57JHMMhle7RYr6Ij/bRebn1zCk/T8TFFvWpzSgNjoA=;
	b=h/uokb/cHPzQKjRVyC/Th+Cf8vNtYCRmjocwVRI0obG+ws3iehwivjSmH+4ZNBeN/smB
	 NnrGPYYCJ3xvv8q62QttabXSRCh661y81I6kI0kowWuaUea/s7ce8NlzH1Wk/Qo1VWoDN
	 rSa7GKa8E0iPivv8GG7j0LxKL/671s7gKnCS8YPzvDIXroNRl8KF5Ys7ZTLKi2FIeNF5A
	 7lf/rhpJlG5Psn2cYqOzN2jrmkoa1YIUipFPeqHfcNBaMccjUzJb8TXVjnIhX+8X7SaW7
	 wWa2fxgPsRlJDimV9Ouv1U1QFKsPL6izjTXevdoS+lJMkNUWujkEgy7cU08TgNtxgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwObeHfc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1062606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 15:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwObeHfc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D241F000D9;
	Sat, 19 Dec 2026 15:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692601;
	bh=X57JHMMhle7RYr6Ij/bRebn1zCk/T8TFFvWpzSgNjoA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RwObeHfcGBFxoP2t0HYONJGZTgDIkMFjMwTH4pmIuBp+RZWER/wfth8q//B33jBb4
	 AKyA+Q0S4p7rfzbclYCDoQ339+if/Xw2RlhRDTijtnZaT0wOh1foGCUsUexQhVDV0R
	 AbgqkGVWmtu+Ws6bTScH1g9ACVUcmT+YpPwbiEIZuYCs3yxrjB0aytkHZUgKSzVbdk
	 b39DdIl29nLtIQDU+0di2FrnCv/4+l1FUDVvE6rQ+a9yjhHErYx9Cb6iynAgv4U3ZA
	 qeWiYt4iTya8xeh2TTv3hxN7b5kJxiAV5Z3J3uqXTXIYklxqJrsnqdmsXVCcd4N6/c
	 0F7Rs79vknAjw==
Date: Sat, 19 Dec 2026 07:03:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alexander Duyck <alexander.duyck@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, horms@kernel.org, kernel-team@meta.com,
 pabeni@redhat.com
Subject: Re: [net-next PATCH 1/5] fbnic: Do not accumulate PCS and RS-FEC
 stats from failed register reads
Message-ID: <20261219070320.4a9579da@kernel.org>
In-Reply-To: <179701723799.268913.12316404763253429985.stgit@ahduyck-xeon-server.home.arpa>
References: <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
	<179701723799.268913.12316404763253429985.stgit@ahduyck-xeon-server.home.arpa>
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

On Fri, 11 Dec 2026 11:27:18 -0800 Alexander Duyck wrote:
> +	/* A failed read disables CSR access and returns all ones */
> +	if (!fbnic_present(fbd))
> +		return;

FWIW I think we should push back on this sort of AI asks.
If the device is gone who cares if the stats flap a bit,
the machine is in serious trouble.. Not worth the LoC.
