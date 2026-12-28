Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467204;
	b=1LI5Oh/1eilxssMiZBZHM2BBcUfwusAwfOzhxOX3fiKcP8BANPl7dhhIm9nPwC0FXOOs
	 BtadaUBswyKizIOvR6EIMQVTy5ju6PEWGQLOine7HnQTRmpf+UN60HneWQ5ChUoJV5IwB
	 HpNRFSnMm1i11xTMQDTtPWbXPmPPi1E0WUNHWuCSWY/wUkATTU2KFfEKAPc1gbn+j7Wp6
	 TAPqUCx0cHsGQErlEi9khHdTEXhgtBYl24j5S9AHvG85KLpVcJgGUGK/KUn8AWrPV9uz4
	 bJNBq5RKBQvFKTTQFp3R3RtN8ohSKFaTW3F8xDz9uRFnGJja/tChfp+Yx5GQARYXK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=E7E9ZHDji/pDxNXCRDJWQq+D1qCFfy7BxaVJVV1d3dc=;
	b=xjpNkdwGl5KTxCA0643j6XlivbIVqg09wIVjgCXuinMO3nqg3x1YdLKfULXeKyoxzbpd
	 nmMMas1rdYwEgmqDGEMSQegbZkZCJz0J9tnXk1xz2eOu/Pa0gdtvKPWXLels7/6ibZx3i
	 vZ5K5EcqEaN+Z+XUC3MKBU3DBWX3UH7bgtppx5n30VCdEk1lxv51xwGG8FSlmScvoVMCU
	 8Nt9hmX+uv7MQlFcoFYuF0RK7QtIqwuACe86SOhIiJ2JqdwPYkaYz5ZRzwIEbw4aUEoUo
	 ILpEZE8imxz0ScdIY514F5TRCogRBvUsQTnGpD1MsMX4/P9OrctHF5YXTM1s/UdMeWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZNaeVF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E72606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZNaeVF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 396081F000D9;
	Mon, 28 Dec 2026 14:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467204;
	bh=E7E9ZHDji/pDxNXCRDJWQq+D1qCFfy7BxaVJVV1d3dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eZNaeVF3g+Eh0o51pFdICf8vWIUJXkaXZMppfq7Aup93s2pkxldVGmNdbq19tPOVB
	 cqDgEMfCDCt5z48h4EyxzhdgdiFbeBT9RK2Oy/fezThXZUcHOM/aVTP7Z3GpQm0iKD
	 DkjMkh94qAJ+XWY4Ajzadx0Fmk3WAFhWpWzvmSq84LirtEumF/hYevwvFAdKGbnInA
	 WsopXREgEin/wxDn0+2I2CFddm2ZjPAW62Pm2w6qxF1P8zEKiDRFmAB3fmS9uOhZWL
	 orlr6UFjeOLslZyArSInkz0tVp+ZgrcOZrYETV4eN0WJLU5NCJCGvUKn4uXH+RXmP7
	 9ATGw4Eg1T6+A==
From: Sasha Levin <sashal@kernel.org>
To: Alexandre Cassen <acassen@corp.free.fr>
Cc: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Leon Romanovsky <leon@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jarod Wilson <jarod@redhat.com>,
	Eren Chou <manbing3@gmail.com>,
	Zizhen Liu <pointerliu@126.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net 5/6] bonding: serialize adding an SA with a failover
Date: Mon, 28 Dec 2026 09:13:21 -0500
Message-ID: <20261228141321.337443-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6ede0306-4e26-4f5f-815f-bb50294159b1@corp.free.fr>
References: <20261225031758.2043429-1-sashal@kernel.org> <20261225031758.2043429-5-sashal@kernel.org> <6ede0306-4e26-4f5f-815f-bb50294159b1@corp.free.fr>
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
Content-Transfer-Encoding: 8bit

On Sat, Dec 26, 2026 at 06:30:03PM +0100, Alexandre Cassen wrote:
>maybe there is a joint effort here.

I think it makes sense. How do we move forward?

-- 
Thanks,
Sasha
