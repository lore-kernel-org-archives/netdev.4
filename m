Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907421;
	b=NK1eFjVgZTmTA78uNV5rzjuYdVEpfUsgwfr/XZrIRcoOrrTGaKA5NKMZ7xVzi6PPwOiq
	 f2XQEEbUOC5nLyGLjJiCfuaNGVtRXAEEh+Jk/iLQCLLFoGcNjVyw0Rb83l4OCX0EVvR8h
	 ahlOl4YfCaekPxePoVZtEwf2qebT3h1b5ZN4QExsxmpUS3m0qQ5lpsKotLeZj6AQP1K+U
	 n0D1pFlS4jmIwWvmJvPuNZCMSU39/bAgY0004R6XB8lCTpjxtDz2fzWwt2nSdnsMh7phD
	 uPHMrlV8sw+NSdsB16ifMxsmf0BqG7NWTsUSdplc3sW1SQwzwg/TyFOtyiY0E7xAdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+LEQ7ArYb1uN9odIzCAC8dfY1jeJy/Yra+FkeV+DG8g=;
	b=Eg4e/I+30D4AhUnC8MnUXpgocdPb++61VID6ETXnvdHJ8U7zz1KoIyaD1LtJXuqjAZXW
	 bI+zkUVqOwvuTer6bQkeKDeLQ7U1yGA0iUlZCMvf47j/cwbK6q+Si2fiDWcqNTeiFPOX/
	 QP1CV0xpiasKL+D03yhdv54T3vXjDnhNQ6Sa2OzonlvfT2t3T8BStdGvdMHJrk6Ewdva0
	 kLWAoPSnLqICW4qwxDPnecLQbTt2JBjjro0YdUNnYiwVKp8TQGyfkEJbBCP3lujUEIOgd
	 QNG8GOG3ipV30LpYt93JPYFTXyQdoUxwsNdR7FeT9U/m8chWb6TSx3zILex+7AqoUww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a05wYyy0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65894606A69D;
	Sat,  2 Jan 2027 16:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a05wYyy0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF6D1F000CA;
	Sat,  2 Jan 2027 16:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907421;
	bh=+LEQ7ArYb1uN9odIzCAC8dfY1jeJy/Yra+FkeV+DG8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a05wYyy0638SbGce2zTffORoCT4bNLu35LifosnWP6Eq6xe/fSkZitJHhB2xgUJEl
	 1VVZLpm0wYMKFWz2bTAdYGE0UgpvotCaR8Plwp9j0CViJCRIzi0IRPZ0TzoenbDXnt
	 kh1toJa+9+GKaAthLlvQdLAJA6vvyAn1pyL/DQUJpwUqJ/ASG4kqblMIiXTxj16h+z
	 tX0EyghIhsD1ODz5b75ERGowPMEh8IXmmknkBFedH7v/iE0K57qLCVPwDTfZU63AA8
	 OoTTzbtFJ1nHAgPoz8sWmqO87/bK37pCrpJvGNeBRwzcNJDVpXwCwxcnWOPWFnzWgo
	 fPk27cjlw0T6A==
From: Sasha Levin <sashal@kernel.org>
To: Haoxiang Lin <1328216639@qq.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shirong Qu <qc_n3ep@outlook.com>,
	Yuxuan Liu <lyx050800@163.com>
Subject: Re: [stable] Please backport commit a970e67a3d50 ("tcp: restore IPv6 operations when reconnecting a reused dual-stack socket")
Date: Sat,  2 Jan 2027 11:29:59 -0500
Message-ID: <2027-01-01-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_688698AF7F82B632A5A8F130C9FA8B051E08@qq.com>
References: <tencent_688698AF7F82B632A5A8F130C9FA8B051E08@qq.com>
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

On Thu, Dec 31, 2026 at 06:03:01AM -0500, Haoxiang Lin wrote:
> Please consider backporting upstream commit:
>
>   a970e67a3d506df5cde346100bfa6a81ff32ca72
>   ("tcp: restore IPv6 operations when reconnecting a reused dual-stack socket")
>
> to active stable trees.

Queued for 7.4, 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

On 6.6 the tp->af_specific assignment is under #ifdef CONFIG_TCP_MD5SIG
alone: tcp_sock_ipv6_specific is only declared under it there.

-- 
Thanks,
Sasha
