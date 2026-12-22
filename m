Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969714;
	b=P9R7Wi9EbGORSx5EQvLnOB2+f+Ff84FYsg/MnHLmkGEVsNEblPvagz/u+KWYtsx77bs3
	 g88wCoyrVT14j/pFkovDncz9UXRkETIoj1SxGPmnBTNOeBhpFSy8BUTcNOPL8jsquhhSa
	 cVwTUnjv3DLZJ78A3obyK7HxxhQqHTDsS+w4ep9bAIGcZ/D7PEZPuLX7JmSx9mY4MJ0CF
	 zD5/Un0VkFW/Mb9QkVA91LXQafHyi5vkrsswB8U2/xy1RLRkR9bsgTupNBnirij1W6t84
	 0kZagz+iuo7qa2qkQELyHAUKadsAPgfXvqjMsLwLGQQ+ZUOjc2MwZJnd4TlPZ7b9OUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969714;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=658BqXc4s2MJj3HhmvriD19DLRsyR5tUnBOI2VSYp6g=;
	b=3Cco7zXbqxtzVMvmted7fr+OlNNr9urOBp0HTHzczHklojOEK/JnMDgS2ET0i5bDsEWN
	 1UwS1ptReEo2WSQZ0XfnyysSr+INLoin3CFdgjiDqUMmipl/Lh6X1HqnxRvfF9XMVscDI
	 8vnOO+CF2OkEpVw9irCB3Uvxsp9LdKXj1icyYuqR9rXmLFf3sCq8bvfTEmHs1ylWUR6c1
	 8EL0wl80Z5f7WFGOismdU2sqqmPL53501ivs/vlqQjqf6FPWlViPrt+o09QY2bJc2W7Rj
	 iPKxsEFeVbOlworxc72u+wvZUK1CwQZLNRG3RgGX8uWbgZ90jpNDQGGGCx5WVh1db0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqTzY99W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E25C606A69B
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqTzY99W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960231F000DE;
	Tue, 22 Dec 2026 20:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969714;
	bh=658BqXc4s2MJj3HhmvriD19DLRsyR5tUnBOI2VSYp6g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UqTzY99WxRJHgkkd6vG1772AsJpMzMkLAWm6DHcm5pK7hSNRJPdzGSgTXmCmtwNCy
	 ltelx+sx4/viJYwPGRkAFYA6cHJDuI+8cd8J3boMDP9fvrcr82aBxBB6hrS7FGRS8F
	 tv6+uHUHIlDZgsAi5lyX6k9YmRJbLkFhANDzA1J6+/ljsmRsOd0dv4PhMvULHGECQe
	 L/28Bixq/3H3Aw8uoSOIq/reXS+CxlK0jjLT1qYZJ/X7gzRJaNOzrIznsK6M68NTPk
	 sLDQQU/rzzLrlInPafUr8FtFnLH34ZSXwOLGPjd6S2WKvF+WfgOdYtbF4WEofeNCTn
	 /1FBgEAOzxbWg==
Date: Tue, 22 Dec 2026 12:01:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: <netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
 "Tony Nguyen" <anthony.l.nguyen@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Michal Schmidt <mschmidt@redhat.com>,
 <edumazet@kernel.org>, <horms@kernel.org>, <davem@davemloft.net>, Jiri
 Pirko <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
 <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
 <andrew+netdev@lunn.ch>, <jacob.e.keller@intel.com>,
 <jedrzej.jagielski@intel.com>, <anzaki@gmail.com>, <brett.creeley@amd.com>,
 Petr Oros <poros@redhat.com>, Donald Hunter <donald.hunter@gmail.com>,
 <cratiu@nvidia.com>
Subject: Re: [PATCH net-next v8 12/15] devlink: add cmode to resources
Message-ID: <20261222120152.61b7a4dd@kernel.org>
In-Reply-To: <a9f8aef7-edeb-43a3-8054-f43a5c193001@intel.com>
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
	<20261211215053.87951-13-przemyslaw.kitszel@intel.com>
	<20261219081521.4cc0803e@kernel.org>
	<a9f8aef7-edeb-43a3-8054-f43a5c193001@intel.com>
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

On Mon, 21 Dec 2026 14:03:38 +0100 Przemek Kitszel wrote:
> > "driver reset restores it default"? That sounds like a odd thing
> > to support. If it's something you expect to happen routinely the
> > user config should presumably be kept. If you don't expect it -
> > re-register the resource on reset.  
> 
> perhaps the wording was worrisome
> I would like the driver to keep the value (own the memory), not devlink,
> as it needs it anyway.

IDK. The current implementation (driverinit cmode) seems to want
devlink to hold the value. If it's just a recovery operation -
re-register the resource after reset.

