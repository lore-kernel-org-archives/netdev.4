Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319911;
	b=hg51rgkwz7zDIeqE035W+GCREd1q3MafkZ86OKAToeE0O06Vbb64Yx0hOpzRm0w9x1Wu
	 /OBUlcZbE9dx5FDKJMrR8HD0+s20rjLiliF4GE2mhUMJYUxrmI3JEbB462MBhWtBvz/8J
	 m/NlFVO8igrVg15uxknrouG9rrHHdPv/0HgxSTiTbybzyDoDVHW/5m/1Yald4qtrAwnHx
	 az0wudLZiUw9NueMJuyBXc4YQ2f4uwbtCdfjOvfBthiGLIaFZy6dXBAV+3cCZcfp6PqCy
	 81Hr93mj/RtFli8o7TLa7+wBux00VSWiauWyhCqGXSyjbjLbE/qn87afQM42iLE4QcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=yaipk6EutRiUGXFosxpfR73P7N3Y01yww6Nc+plaMbyGMf660ecL+02Z5UDDoXl7C53u
	 lq/oAEi9FquO258LqdeTKbCtJ28nQ/c8ABzS9960lT+VpmNHV/1izSvEufAGAZY5IGOLO
	 6JnGTp4GDSJ3SwK5GqYASLEtheR2DPyt05YwWaIpU+MEzWk8IymGGita6qcbvTpl2d94L
	 foP+c4ohlSvOgdagunOK48ZmNAZHjq/E0iUS5Y2lwXYl4ouM1bIxQe6y6gTEN93HmNH0Z
	 QUvK2YVcMjhQ2FYs1ULVNG8exRcJBzebh/GjYRGyVaWhaOrIjqiw2eZ4Oc9+3m1SMqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=milUyJen;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646F9606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=milUyJen
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F181F00936;
	Tue, 15 Dec 2026 07:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797319910;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=milUyJenC6nq3WBHAEO/KNYs8kFU1z3TYQk5XDb5FBiiKZLPclGsMoIixaU8rQziR
	 1v5b+ExNLbNeWqDAW55vUZ3jZH+I/c2KMTUMi+IBgTPCVKbIeZw3t/KPiUygSwl1Fd
	 tN0CRkRUKItGq/ReWUrfK2xUgMXyaivMYF1SCk6UCrMdWNsk9J8drAfKOiChEJj+pb
	 Y7ggzku+oPnZ1/bsgKYdXOdfAINN3HP3wcJ9AYQmUhLReQUYKm/CBoq/QGuqSnGDGN
	 6NyHBJzjgSastsMZ1VOXRUHkXWF4LhilMJIspDh6P9R6yMwRSzSA7k6A/xyqjcLw7u
	 gU8GuStpMuRGg==
From: netdev-bot+sinfo@kernel.org
To: Alexander Nguyen Nhat Quan <quan.nn24022000@gmail.com>
Cc: netdev@vger.kernel.org, hauke@hauke-m.de, andrew@lunn.ch,
 olteanv@gmail.com, daniel@makrotopia.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net: dsa: lantiq_gswip: use the PVID of the port, not
 of the bridge
Date: Tue, 15 Dec 2026 07:31:49 +0000
Message-ID: <179731990996.3294.17173285868362462768@kernel.org>
In-Reply-To: <20261215072830.974227-1-quan.nn24022000@gmail.com>
References: <20261215072830.974227-1-quan.nn24022000@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
