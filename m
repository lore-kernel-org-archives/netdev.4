Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798916990;
	b=JXsEWwYMq5jnO1eM9NWK4V0s6/R9Uj3IVSOB+I2HZbZXnzMT2KNoTKr7CwOzXxq6h7Ks
	 TfgHQE6fSffnIsJUMwgIUYhZvJdAsm+nfTQXLuEcj3sP4gthm2O9MwRD7ecFbwSqqxeLQ
	 2QsL12vEfybmCoiNX6Cf1dV+AxL9xODm41DlS7KCPHsKwlCQATvTEm+t5Hto4uuNvBBzC
	 cBlUHygcboQbN2QGtyUn19OvoG0J46CBhIT0o80e0rP/XPJajj8hUqA+ChIruhb+SUkwu
	 Bdj+jUiRnFLdSudf+lle1j3n9xNr02aEQo8VpjaW9DMPm7xg/WMlBRnBp/x6Kc7/G1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798916990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=oyVyY3JKXXJNB9tloWDiMDvkQMx5owgHXig3/jrnV0q6KVkC3HVfR5BEg2XnuDJVPxMW
	 WnlJ8+ERg0XQR/CO6ZJawfMFVDfVY9q+KyJZq84VR1lZyuA7ttN/pUACAgaEjXTMqALWC
	 Gco2HeSCijmD+Kc/9eOCp0cMZKitoHVD02Zub32ir7cQbwtdYIjuMo/884krIVYGsMzn0
	 Rcpr7dELPdvInyyDHIBQuMjiGQoSt9h/XD31P0pxkljPvL+5+Z4gNai60WwRwGPhjtp3x
	 1PF3paSAAXAPUSGclBlSCF3LeYth8GpoNO+o9Nbkgo3UK4WTaaY3h/BaY7/z8h71+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQzDcugJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA79606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQzDcugJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3F21F000C4;
	Sat,  2 Jan 2027 19:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798916990;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PQzDcugJ5r258BZl6Hlt+ypCbjFMmXz4pYKuVcZJiJxOaPyaMQV0QFovs+/BNnARQ
	 ybuJojzMfwgZp1NF0YwWpeS/2rp3cQG7rnhVss0X+O3qZspAbh8fCnnXgMKc+gXDid
	 F0TPwuDdxZJHT247cbmOUkUrXQcbcTRPBhe7cf5i5/+YOw64Z79GuNnkakyrTES+1m
	 32jIQrQN1aHzWvbULpRK5hNIcadVAB7tMvKZqWDsN9KGdCtHf8wpJ2K5rZX2plWsm2
	 pkTrQ12FnR7IkaDq/7hNkWFfWTSWQ+Utr8S+Pw33uOAWV0sDIxcCmUtavz6LfSjzdU
	 tASSH4v0xpQZQ==
From: netdev-bot+sinfo@kernel.org
To: ap@cwasec.com
Cc: jchapman@katalix.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] l2tp: ppp: check access to an existing tunnel in
 pppol2tp_connect()
Date: Sat, 02 Jan 2027 19:09:49 +0000
Message-ID: <179891698954.3287.16680074792768718145@kernel.org>
In-Reply-To: <010201a2d7ca9dd0-1d5f9f5a-0c81-43d2-a6bc-6a4a723e740f-000000@eu-west-1.amazonses.com>
References: <010201a2d7ca9dd0-1d5f9f5a-0c81-43d2-a6bc-6a4a723e740f-000000@eu-west-1.amazonses.com>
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
