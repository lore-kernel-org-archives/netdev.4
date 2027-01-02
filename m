Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907418;
	b=e9qqlkb1yo8Jwg7i6C15WYa13TTKiCy18Q9j2DC7OfBi/uAkmKqM1ED2TQhXRIHIRTUM
	 B15UKYq7Z1oiz4wUoDCKT0kT9E9vqDfnBZkn0eZOVvEqZ2ss6r74XVij7Toxa+Cd4lHMh
	 6taLniFZH0bd1bRuun8DX6vRs5MsjZ+UnjmehKP2LYoGXHWrh+eIL5Wuzx9wpql7EIQ7y
	 EKwv4UCf1hy7EW7iiFQrNeDn4VKfw5r3Jnq3CZ9Mfzhwpd/0uwekoOk+YodqCfNiamC7J
	 6ro4XzZ0slqm2/dR95ubr2hpRv8OM2vwBU3CsNo6I3UdZQ2FvUH/Vu2SIW+SZOi83tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rPHd3gNeD0OdrYkGOOlso9mJUlXpMV445RjG1hNswM4=;
	b=I04IDeUka+ArFgF6UuFdaiLbMybGo7C8v0s7gXRH+RlGYdzztVnjUR6L5Bd8DbvnLqW0
	 N88LZ6CPOMZfFiWWS/yVYRjzR+NFNLBARb704HLAVF3K6X4xAEsHKFUuN+WqBO3ZtAA4b
	 6jQ/ENRD4oI3tvQzAbE0S5YrkCDzkLZeVOx1c5NLB1uahiU44d+TsEzDZqHJ0V2V5ZfBC
	 AfD4WeBrOMoJyNkmk0sJjpc9fxAaxQrg5lZr9v0651UI7/d1mYfovMgcsbgtdTqS9zpvy
	 fzY5fjvs8sVjcEj1RBDdAV/L3AHRPu2fIamjT1m5YuAKjfWmthVpESCH7mP/AqSks1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjEAtb5Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4297606A31F;
	Sat,  2 Jan 2027 16:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjEAtb5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4621F000CA;
	Sat,  2 Jan 2027 16:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907418;
	bh=rPHd3gNeD0OdrYkGOOlso9mJUlXpMV445RjG1hNswM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjEAtb5YYhWNJGHQ4VnDEVWtm03N5CmT3rHEf3dd9pITmC65YxG+0tWTXHD62alAs
	 A5Kz3BBpvNp87IzFaPcN24wYf070xloYpSbBpwqrQU6rQNEzcZolmiVoACpl/XHRXj
	 q/iPKYQBHAA8cff4qlLFQdykJEfPBPOwNp/Ylk2AlPNBS0YvQL2MTZgZNPCYwjJHCF
	 3Iey9AJLe1ck241R7QU6V0QDIWkPLP+bPBoNmgRthGXrg9uovdiLdEfQcAJCdKUjUC
	 AZf0/TeSs2KE6mEIsunioU54KZf9W6RPruOsqXuX581o52FWUfO35SJd5d1LVAfiir
	 10lX1H/8Cwagg==
From: Sasha Levin <sashal@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Pavan Kumar Linga <pavan.kumar.linga@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Joshua Hay <joshua.a.hay@intel.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Kevin Berry <kpberry@google.com>,
	Brian Vazquez <brianvv@google.com>,
	Madhu Chittim <madhu.chittim@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Samuel Salin <Samuel.salin@intel.com>
Subject: Re: [PATCH 6.12] idpf: avoid calling get_rx_ptypes for each vport
Date: Sat,  2 Jan 2027 11:29:57 -0500
Message-ID: <2027-01-01-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230182527.1119071-1-rkolchmeyer@google.com>
References: <20261230182527.1119071-1-rkolchmeyer@google.com>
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

On Wed, Dec 30, 2026 at 10:25:25AM -0800, Robert Kolchmeyer wrote:
> commit 822cd0923344f03bb568f8a675fd1b955f9e858c upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
