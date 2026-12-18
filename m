Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568081;
	b=dl+vKE4PhBNxFryr5jGKSSabJRP3udrapIQEP3Y/HIvHJOR8OJPDv43fP+DRgcQMPvQo
	 GGBG1f9jaVsfk65zUuE2uVDnaWQQrAYXIUQPjXhQ+F5AE6ufqOtoFUTGoTPvBwrkv1pbj
	 UD69mzVLok+Zcqc4hwhzMXN3aBwpkef/ye9yP4TL5sEGJ58TxBsSkO4E9v8Fq8dnOT2bK
	 h45RXrt3b3h3b1fI6TtMwSc/Ag8bgiBiNCgJlezuDanZEb930edx1N2F694vk5fevnozm
	 W0OdyiS7tP8SZVthTR+uJ4ftdUunks4R4CgtglfTPEpZzshNQLdI8cBzgdQd3EoO/IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568081;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=toAVnV+jIbdBEa3HMBB6gEV3+lfqg4sO858oGE/Ouig=;
	b=rSk4yWjNwFHD8vdy+tkdoTtM4VAjPevpipH2QY/zVvWboHNbzSsmxLPb1uWMu/20ZGJ3
	 r0KGilAe8RcIR7LHeeSyrPt0wnKBoI9/lBPLj3bkP5dq3dxme+j37xhRg4X6pA/IBFkTC
	 zZF/9bwBcAjBsYa2h0yr+GoMHWAQqTvrVu1e3bot6ZxoL1NlkrFgYJtMtaUIxm/ybLYUM
	 6a3AjfjZWioIm0tAGyyFm7wA0q3+4NKtXmTIoRusEIAeeIPAEV6/693LKe/LavUK1oyiJ
	 6q6w/VBesDttyan90699Y0AF+lrgUroksKzO2sMD2rLzjaUkFr2Z64UfQCmbu31e2kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=WYyN944h;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1358A606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1358A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=WYyN944h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797568069; bh=toAVnV+jIbdBEa3HMBB6gEV3+lfqg4sO858oGE/Ouig=;
	h=From:To:Cc:Subject:Date;
	b=WYyN944hMdsb9UPRTwhgpKiNa+86bG1p+OQxLKLuGlaqRxbTPgz3OdyEVVUvBHVYT
	 Wkacik3J1duflkTUZxFaBx95hdyVvPAccj56W11tG4JTy126GbzyGEJ4yPaeqrrj2S
	 W7lQUhU1T9+4oiF+zCyPWfFbvi4pMjnq5M5jxa5s=
Received: from LAPTOP-A8STVENV ([39.170.111.4])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 6EA25646; Fri, 18 Dec 2026 12:27:42 +0800
X-QQ-mid: xmsmtpt1797568062tcgi2kzie
Message-ID: <tencent_DCB322CABD5DD8510B1400EA9CB7A6927B08@qq.com>
X-QQ-XMAILINFO: ODafEzNm5Exj+B3QabqQsdR+siIbwOxp/8wASKb7BqdfqoTjZZyBxbfcaeyh+z
	 r+bZpVt/Xe1bWEEzpHkcqagasA+Ysnd5J3EKI1SVsM/gMcBkf4+21SlxeZJTBNRMuppgW7B2/5iC
	 ueb1xbp6AR1MZJg5Rd+3drYmDbaXjArUZ6SC5lenK3D++xc7rbCpOANIePs4ZlBFbRvMHBW3yfj0
	 XLsT0FavohGFj4xzt5C5q3ynW1Ss6UvoZGxs1vEbLqxb/wimbxp9OD7YAmlbDWS9MBdvfuch2ZIf
	 QY6TdJs9bh7UTnmhMBJThPf6x6JQ3YoJaMpq77v6kPQ6hAp0WqTGgDZyDTKcXFyUXjNYXlmLnGH+
	 T82vbFPYcUD/kyayiOtyo/wk8yLRjL7elTRsbYFFElkYvSXWSYjAPlMcabDYe1PqikRqd5mUtNxp
	 iSv9W0oHm6/yKVCJ0tIu5iENnYmI62UnbKRM8x3MwL2ysKyxkh3lbcNFriMTJEbIDYeM5foxPD0/
	 RCk5ktZrt7kqn+vod0v2NcqGb2pw5oAKlxwaSh8UXvk4Od0CXmDLQLad1TVkR7Div6Bu7xmf7RvX
	 o7hZYWmAKD6IBaoX6fKTcJdSROnukp6jNaHCa7nX5THPVzAGK8aYKfeGm9aAITI0PWXd5WuaWAI8
	 P6kgWo7F3X8E8+MewH7BB5a+RDi8kzJzdoQcLP6Qk1G67I7trFLkOwhE7LUWp2A6igBztW4AvNPl
	 nFmy+lwjc15r2NW4NfSETtnCim4ahW5p55f5xkRaAhQOfFx5Dv5zVdL6zcHNDg+3UqCa1DXlkfI5
	 8J5prz0jKxHkKoTLOifuiOLm2m+W+3okNQnd1M77MEhJyD6xjcclm7GXVYbYiXgY8GnfuhX1J0SJ
	 JHLJJMdd/YlQlwLvxbnZZ9wI/aix5dQilqj8hV/N9+ySY0pldW2zzG5th6GHMuq/i+v9XdQru4E9
	 SpYKqLorWP68WnwDtej58AxMh4cUTEZs8PxHGvB5VFQvhPdOUfsm8uXm2A+UyEcsN0UelQck1Mzz
	 12Rggg5f5TbBNgdVLXdJizBKm4NZatS+XynI/MPUN/f2dR/k6o
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: horms@kernel.org,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 0/2] net: ti: icssg-prueth: fix node and fixed PHY
 leaks
Date: Fri, 18 Dec 2026 12:27:38 +0800
X-OQ-MSGID: <20261218042740.1099-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Split the device node reference fix and the fixed PHY unregister,=0D
as requested.=0D
=0D
v1: https://lore.kernel.org/netdev/20261128165947.320-1-2522445001@qq.com/=
=0D
=0D
---=0D
Yuwei Chen=0D

