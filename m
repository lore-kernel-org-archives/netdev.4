Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768574;
	b=p8aqvGub+WnNpyDimoYKRMk18feMggQAOXBYDyAiG4OSmXyKlWiT0G2UQwDQgl1v3r3S
	 SqxHrtdZdZyEkoIOY6Z5mYRg+RR16o+XfSenf4kv1vw4o6Jn3qW6iqWB1bdCgtV/z0hQX
	 LDNJmZifMunoic0tZb6sriLowCY9VFdZ3pq9RpF52hm9PlFiI+2Ml4+g4sf3BsdV+0Dl3
	 Y/9anQqNrBB+fMIbgnL54ETw7MxYScOWR/bE55OYirK9yJM/u54q3cRpi3hn/B95gOgKs
	 5wgyz+oxy5S1C0gsOwrhx8iMJiE0rXPT+RjiMWVHlKG643/JbiOIjkMpLQ2Xn0N846Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768574;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=EGUb7xv/Ii+UBMU26PTC0jdAw4l+cNxkfQPpCX41TR4=;
	b=dKeZ3rgrKuu/EFEvMYez92biPCDShAj9sdOb8VurkObHG6xd6cta3RwK0oI8dv1NhBeT
	 /C25+K1tJE0NNbnuq4qqvPvyvDt0j23Ay7+jFgTQhfbBo+0eZXxTAIsrc1FfbUPV5QEib
	 ezWPOMkxx/gtBe6HfP5AE1LCtEUStpNoDCoqjnAzU8bG/d3jcoUjT+rsjgnAtIEk43Gvr
	 EICmXbNU6B6gJYXLeCMLPcbQhBKuZCYDI2ZAmtKL8asNmEOu7JUVt1h0AH36cBsgAI47p
	 OCzkm2KmNftEsBHJ8w9W2i1wsvrH8s2Oi8O+ExGlXzECN9nk0dAimOTxWL6/w1pzaxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b="LhM/VSQO";
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DF2606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=LhM/VSQO
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C8E0F1D87D9B;
	Sun, 20 Dec 2026 13:09:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797768571; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=EGUb7xv/Ii+UBMU26PTC0jdAw4l+cNxkfQPpCX41TR4=;
	b=LhM/VSQOP/K9hGvuibmGvoRILEPex4x6Q5NMpgnAHC17McnQo2L+v+bHOOMZRE2o0GW5Xl
	LG4268F+yTq0Yc/M6yHKj/WmK49j82+dnNK1mpvzhp2VVZSJEBMzCnugCtfcofXXn0vZay
	/mD7gkAup11qWqdYqA6z34UFAJfmhifzC1uvFnfw2Orq9sdvNLlYvWzgOF7NUptIrn4YvC
	ZKX9hg8KtwECYgDGzZv4gvuzIxGASjpoxD0Ri7Bf5xgKdPz1VPmXC9H5oEhX4iZj4E5m3E
	nn2xCMI+C0g51yP9rQtHVcXp5HtLs9t4sXy9wIrL0QNRYGLQmpG4CjtmSBEw5w==
From: Michael Auer <mick@yoxcu.de>
To: Alex Elder <elder@ieee.org>,
	Alex Elder <elder@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next] net: ipa: report TX_SUSPEND wakeups to the PM core
Date: Sun, 20 Dec 2026 13:09:23 +0100
Message-ID: <20261220120925.2488059-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <e5f9b9d5-2000-49b0-9f57-da433fd65193@yoxcu.de>
References: <20261120202930.345970-1-mick@yoxcu.de> <ca743abb-5ab4-4157-bb9a-b5ed97f1faa4@ieee.org> <e5f9b9d5-2000-49b0-9f57-da433fd65193@yoxcu.de>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Alex,

Gentle ping: would you be fine with b), reporting the wakeup in the PM
core for wake IRQs set with dev_pm_set_wake_irq()? If you do not object,
I will send that to linux-pm with you on Cc and drop this patch.

Thanks,
Michael
