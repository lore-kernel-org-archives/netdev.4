Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159859;
	b=beWvCcz6AslakPQKyn1t/Aun2s+oIUX0K8cw0sCuY7SGKOAxb4sSJSuWgN0MR/yTaVt8
	 OPYFgtN5bnYn+/FAnEgVhl/6YRu5qOjSV4tdMm+G6ULYXuLCPeQ0phT/OURywKzI57Vj1
	 vupcKudVnHNQg9lY1aJDGI/4gJLit8xQTafOnK+86GYr7puJ2Ogj/t13F1N3VWH6BWxqx
	 JZrSIU1+hiXTinDbrbRjn5pA8lFwwG4cy2g1YqUlzEAhLX4o2zsntjx1vlXCZpNtge6/d
	 aG9HuzX9A8AqlMBONcmf9ayII0QDsSTqeeebcdSU9ZLzn81SfgQ6rKeYafwtT/CvLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159859;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=nW1LPdkSpBxD/MkHbZzrbt0I3v9IPjGyaaMWkTwC098=;
	b=Z2HAmf/2URxw+vltT0f1lyepAsprTA5/UORF0GXrRcW4mCM7oyrgYWoyNqy+PaNPJLrD
	 cigGQyp/5lgPnMc0dr90sLjTatSSivKSgBZJK5sZaPRyT+Hc1vwdX9QhbH08fbwlao5bg
	 t7ouIQbXFNNAlAe4XAr38YcnY6g+PsaRK66Dv7iHdOIrkrEUyoNbH6gBw+ipyt/R5J+6C
	 uVdrJArOOK2X6MHScMDVVuSKfUtv0q/0n3Lcj9D2MW3MUKhu+QeAvN74pubchNkC75Wai
	 sY4TyloUQqpRGJvTnlSFnKeTqmRlPQ5IDz06D19EadYdr62WOKvEwxN/qeUB+qlnOEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cd6i9wmO;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9959C606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9959C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cd6i9wmO
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:fccc:93e3:ece6:15e4])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b9a0b39;
	Sun, 13 Dec 2026 19:04:07 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	brett.creeley@amd.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	sln@onemain.com,
	allenbh@pensando.io
Subject: Re: [PATCH] ionic: clean up NAPI for hardware timestamp queues
Date: Sun, 13 Dec 2026 19:04:07 +0800
Message-ID: <20261213110407.2215396-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179715831264.3294.175764732116433388@kernel.org>
References: <20261213103217.2087141-1-202635561@mail.sdu.edu.cn> <179715831264.3294.175764732116433388@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26f13071503a1kunmabc658ac153288
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGE1KVhhIT0tCT09LT04eQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQR0YGBhBQkgeSEEeGB5NQUpOHk
	9ZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=cd6i9wmOaIK4742so5DpVB9aHrQkiRwk3CFGIahZmxgHs6dp7Xtf8JagxbToGpRxSN7W5y4/5NOW7NPN5dp+MVKZOAEiWMYxQPVqSfV/jFiVQ4hEpQ3y2T2SV04/XGjheUTglTM1VLAzCe3mixn3A0WD5ISnV/dc0pFYMWx0kNg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=nW1LPdkSpBxD/MkHbZzrbt0I3v9IPjGyaaMWkTwC098=;
	h=date:mime-version:subject:message-id:from;

Hi,

The IMMI static analyzer flagged this issue. I reviewed the queue setup
and teardown paths with LLM assistance.

I have not reproduced the issue at runtime. From source inspection, if
enabling a timestamp queue fails after NAPI registration, the error path
can free the queue while its embedded NAPI is still on the device list.
I have no crash log or stack trace to report.

I have not tested this change on Ionic hardware.

Thanks,
Guanxin
