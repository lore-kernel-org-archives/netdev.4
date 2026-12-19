Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697056;
	b=4M+Dq6JlN+oAf6yYOfbndOFnRmPug7yRjsMiQafMJOf3pOpmATbT446qEfcrRzWfQ3lI
	 45Z0lWME+wDqSeLZFYbADa2s3RrNELyx7QRelDrV79IzB+RoDS9EizzHgcVJMwCdznvcA
	 daLE/OJTwy26fcYHY5jni6Onmn0Fwj8viXgtQ03nXMcKELIQTW7W0bxQfzTEnXYd2GfMa
	 e5G+znQn8dlxKZJDWQ+UFH0bqRGYCWHv+RjNR6aQFG3FyUQ1zas1cydYsErYxWjBRdrUt
	 lyaY4gHpt5L2iWt/vmdYQsw6OyVrW6nnPefC0VOkcCD6svWglBzKWJQjpDv30l8l4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697056;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ynT1QAFyRdrK08J0Xm22cs2fzy5PCThTIdVIdhzrTaI=;
	b=O0tA0p53KqfC06O7zAmnPmOa0BAtW5ziIzckc5oD068S0qBxY59hp/7g/mvoGlmlltJF
	 XfHnkk/d8IPu4F0DdhLm3+u96VZfhPK5nVypqOfooL3+I8gjiy3FLuxD/6BPizvPn8/2I
	 TRPu/hj5D0p2LtzwgU/fAB4MPtTJzXt8UQ5EmroSD0fxjc7eq5CL7yLA0ZCYLxyYURV2V
	 engJpcHv2gGYtyZK26c6SxjzDXFAtpfRTt+4sg3ITkSIVT3rw9HF1DAFuJnU18bB9yp6p
	 h1sDQubNxhy5XlHOZj2SUhnTnjWCe+JTDsgnmar3TfG6V30agcNmIyI1QIeUyn6xIpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/VFY24N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20225606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 16:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/VFY24N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54FAC1F000D9;
	Sat, 19 Dec 2026 16:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697056;
	bh=ynT1QAFyRdrK08J0Xm22cs2fzy5PCThTIdVIdhzrTaI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=U/VFY24NJf0w1AHM4PC5PBDag10CL+qRyXcmB2Y1qgGcQipYz8zjZcljxpMiHnrVe
	 llhrPDs7A55lvYf7Gg8RBnB0nAwXaW+KGrSGDrbhoorpLeMw2gb3Tl4O/DvlzZxF+s
	 qyTPK2AmDhqgVCHRa+BEmr7lnX1UPHl6Y4KYWNIfEaZZxEshb4rQCf4ppkI1u2Tq1v
	 TaObwPvCCj3paN/nZ1s5Tv97KmxJKAuFVqNftN6jKdrUrLwyd59Y2jgvlw0m0wWXgx
	 aU6OYBuaKcTCIGxMTGps3HAc/gHmi8BqrUNgLyRVkp/K0VrJEJluaPC542eN2MrPAV
	 YOq8bVbuNutWQ==
Date: Sat, 19 Dec 2026 08:17:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com, Tony
 Nguyen <anthony.l.nguyen@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Michal Schmidt <mschmidt@redhat.com>,
 edumazet@kernel.org, horms@kernel.org, davem@davemloft.net, Jiri Pirko
 <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
 skhan@linuxfoundation.org, rdunlap@infradead.org, andrew+netdev@lunn.ch,
 jacob.e.keller@intel.com, jedrzej.jagielski@intel.com, anzaki@gmail.com,
 brett.creeley@amd.com, Petr Oros <poros@redhat.com>, Donald Hunter
 <donald.hunter@gmail.com>, cratiu@nvidia.com
Subject: Re: [PATCH net-next v8 00/15] devlink, mlx5, iavf, ice: XLVF for
 iavf
Message-ID: <20261219081734.45f553ed@kernel.org>
In-Reply-To: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-1-przemyslaw.kitszel@intel.com>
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

On Fri, 11 Dec 2026 22:46:08 +0100 Przemek Kitszel wrote:
> Each PF and each VF has one "rss_lut" resource, the size of the RSS LUT
> it uses, in entries: 64 (VSI LUT, VF only), 512 (GLOBAL LUT), or 2048
> (PF LUT). The "whole device" instance reports how many LUTs of each
> kind the device has (size), and how many of them are in use (occ),
> read-only. On a card with 8 PFs:
> $ devlink resource show devlink_index/11
> devlink_index/11:
>   name rss_lut_512 size 16 occ 0 unit entry dpipe_tables none
>   name rss_lut_2048 size 8 occ 8 unit entry dpipe_tables none
> $ sudo devlink resource set pci/0000:18:00.0 path rss_lut size 512
> $ devlink resource show pci/0000:18:00.0
> pci/0000:18:00.0:
>   name rss_lut size 512 unit entry size_min 512 size_max 2048 size_gran 512 dpipe_tables none

I'm really not loving the extra instances.
Makes the topology so much harder to grasp.
Can you not register devlink ports in legacy mode?
Some kind of explanation of what you considered and why it doesn't work
would be good, cause patch 14 clearly proves IMO that the approach taken
isn't obvious or clean.
