Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979741;
	b=V/5L/yjz5FdlmIwsxwq+eFaZ+TJbmQNU8CjRaaYOk8OlreeDP6AzWh2GLaVyfW6UAjyL
	 CuaQ5+aim7QgAFUdVwGfdii8pqvLD+uVkxsvuSMPX6qSOGXlnJM4tYgpzuq1BHQ1S/WxD
	 vcLwHS9JpI7H1w8w7YVIhtLUQz6+10By4D96Bmg0AOlyKyyYqQQIo9vScvAFI67T7JE5o
	 8tBMoJVFm1YX9X1eXpZs8EAUzEGFwnL/BObqgWR5i54AB7Qka0gvDWtvTsAW7Niyqqnlr
	 F7emWoOdpZ1n4UpZTO20dcQSMgtwf/B3G8iz6z+NmMY8lAiMX45UjVDN1htj1Dww2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=cQEs+wsK48NVm5v285Z1Y0erqu3b6AcGpnQXizMgybT5Z2uuF/eLWpijRdXDetQmF5JG
	 +ySs6PDuM0XJsEqmUbvmX5aFvPx3mcq6S8h8K5KuT73BTJ+R2MXzqi+ePaRarqbdPYmPD
	 P2+zeO6Jm3PgETPwCWkk/Wc39rJQuU7evDX3Pf2VAa9GXeCV1Gr3bwFuGfWsGfdh3dZsV
	 gGYArF12T6qUI7cgCp8w+VLfTiqgBKxUbgrKKZZraxzkvvTkGX/UMOMJuuszBSCBDz8y6
	 KyI0YyKy4IwfsgbRAiMXOjPAW5mnCCpxr6waF/weYbzYeItzLuTgvRuZn1BGsjr88OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQIK1ew6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEE0606A681
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQIK1ew6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EB11F00A10;
	Fri, 11 Dec 2026 09:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979741;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QQIK1ew6LVV6A8rgqCZjogWb4oER9kRh3Mq78lTUOzSxMj1tJ7kizYEi+7j1Tz0VS
	 KwyQ08hEE4ypQl5igZZWHeqmiUP/a77ddRYOtANPmR85BJ3770GDOAP/9H85NndpsI
	 J0UphmoiM77Ifu9D4yOx7Oqp3aPX/FvYs0stt3LVmadlAnMpHN/1fMk+NPiNHhVuFQ
	 nlejEmOm4NuCzcYbef9QWx/78WxzDKU73X7YJTtqajajfwgBRW7IFIAkCn650PxQwh
	 duEKxV4J/Vz9Ts5H4OVyClU30DTRkZt1ZNYAwk67ARbU2L3SmUagHFfXjvZyMuYuGl
	 WQeUXUfmaK8iQ==
From: netdev-bot+sinfo@kernel.org
To: Yue Haibing <yuehaibing@huawei.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, tom@herbertland.com, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net-next] ip6_tunnel: validate encap before updating tunnel state
Date: Fri, 11 Dec 2026 09:02:19 +0000
Message-ID: <179697973994.3307.13437164035413853433@kernel.org>
In-Reply-To: <20261211092354.657467-1-yuehaibing@huawei.com>
References: <20261211092354.657467-1-yuehaibing@huawei.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
