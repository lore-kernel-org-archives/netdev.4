Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360420;
	b=ZAVyX6eSYprOG+ifivUsVmkMlBf+gdov1SAMKzAto3gS/WwyfnrjvBGPgEfZybooa0bz
	 VKSVBKpRdEnpu2Smw7Y3cH04LmVLmtHEJZb3tvyEP3+8LSJkb0VBQbhFZVLOlkYIOxlZ+
	 FbpFLk/lwmWX/BSzB8vx0NmVas/DA0GbW45T+IjBT0Io2I8YtmGRUa7voROIzXpUi8eY+
	 q3WLNaVPbup3GDoHSKLl/k5Y8c6HJdVf1hka+MRp817cJknUNpjiaz320kacQA8/k3wSH
	 QVArKhXMkZ1Wo4Ic7Vzqdqw7dzAlcbAQ39TSJzy6AeWg6jj0gD+7KO4wyGEko7ETsqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360420;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=q83GT0JnFEDGA7TCn929aZdil0CJLnA2KzdZ10qMN+I=;
	b=qdoRZTlvTXoG9MxwGZe247KSyyxWeNuZsncmV/uqiv7c1qP876ts/CmMf1pMRtQHG5OT
	 acmWQnZqrCKmT0KBj5/hBjeXmI4t6/zOaVUESVND14zr0R4M1QS3uVwSbADPZRpsYvGbv
	 UlDvFm+eLKIlYIla8IcV4hN8M/8xDOzLSjhBGPAYjZ+dsEH2+UB3TsjRqT1mVjMLKa811
	 U9z1EEu+zz2RsEnuQQtPhljPGBB54bPoQH+y5Hg89gl6y3xMJaqw6fuNL9mcUQwNRulcs
	 cQ0jz4tD0pXbNCBYkFb+X3UZl9ZyIBi01jQHm7yD4IyHr20upVbnGQO07SLbPobsW0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK6GTAi1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A436660A2604
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK6GTAi1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F3061F00934;
	Fri,  4 Dec 2026 05:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360420;
	bh=q83GT0JnFEDGA7TCn929aZdil0CJLnA2KzdZ10qMN+I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oK6GTAi1RPyY6FLwIywaiaIKNv8q0XRxYXZGJAYLjdyBFkC+DXoFjJc6C7ZgjHxaR
	 D4izg3/gtpUiFhPx9NactAC86kvhpRYzge4z/oSfIWbMzpzenwyw/hNn63Mm2uVqXf
	 2TiKIGCpwi6y9/wg7OuvLycsyslTI2f3eUeqmSoidmSW2iirHx3JFEKy7icelADmwz
	 H5tdbZ4jIMHT41jVGsulY8pIRttqV2bgU4K7NzxSYrHTp/xaOESKMpVN9ftHPEaQVH
	 /c6rOx6wNA73YoWv4Z9O6CAp0k4hJu/3bV3rjF01cswo+890OH0VsMovtLg7Dwfkup
	 eXpzrCxfL3urg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB113924A7A;
	Fri,  4 Dec 2026 05:00:20 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH v6 net-next 00/15] selftests: net: adjust xskxceiver to
 drv-net
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636041864.834438.17651518739467774803.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:18 +0000
References: <20261127150527.1122049-1-maciej.fijalkowski@intel.com>
In-Reply-To: <20261127150527.1122049-1-maciej.fijalkowski@intel.com>
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: netdev@vger.kernel.org, magnus.karlsson@intel.com, stfomichev@gmail.com,
 kuba@kernel.org, pabeni@redhat.com, tushar.vyavahare@intel.com,
 kerneljasonxing@gmail.com, bjorn@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 16:05:12 +0100 you wrote:
> v5:
> https://lore.kernel.org/netdev/20261119164636.1071385-1-maciej.fijalkowski@intel.com/
> v5->v6:
> 
> - new patch 1: stack overrun fix split out of patch 9 (Sashiko)
> - new patch 11: poll the RX stats, a single read was flaky in CI (Jakub),
>   and retry a busy queue bind for up to --timeout seconds
> - new patch 13: rename nsim_test to sw_test (Jakub)
> - drop the README patch (Jakub)
> - use NetDrvEpEnv(sw_drv="veth") (Jakub)
> - busy poll over veth too (Jakub)
> - set up huge pages, RSS, ntuple and busy poll per case (Jakub)
> - reset RSS over netlink, drop the queue-out-of-RSS check (Jakub)
> - use ctl_file_write(), set_ethtool_feat(), ethtool(), ksft_pr() (Jakub)
> - steer the control connection to DUT queue 0 (Sashiko)
> - fall back to IPv4 if IPv6 ntuple rules are rejected (Sashiko)
> - detach XDP and restore MTU after every case (Sashiko)
> - mark the tests disruptive (Sashiko)
> - xskxceiver fixes: multi-buffer in SKB mode (if max MTU allows), link
>   wait, MTU restore, XDP cleanup, POLL_TXQ_FULL, --udp-port and --queue
>   checks, huge page probe, TX bind before READY (Sashiko)
> 
> [...]

Here is the summary with links:
  - [v6,net-next,01/15] selftests: xsk: fix the stack overrun in is_adjust_tail_supported()
    https://git.kernel.org/netdev/net-next/c/22a96674d243
  - [v6,net-next,02/15] selftests: xsk: factor endpoint work out of pthread wrappers
    https://git.kernel.org/netdev/net-next/c/8af9661cab73
  - [v6,net-next,03/15] selftests: xsk: size the TX UMEM in HW_SW_MAX_RING_SIZE
    https://git.kernel.org/netdev/net-next/c/362c5551dde8
  - [v6,net-next,04/15] selftests: xsk: drop the single-interface loopback mode
    https://git.kernel.org/netdev/net-next/c/0fa1ccb2ab0e
  - [v6,net-next,05/15] selftests: xsk: collect interface capabilities in struct xsk_caps
    https://git.kernel.org/netdev/net-next/c/baa1d24a1be0
  - [v6,net-next,06/15] selftests: xsk: split xskxceiver main() into setup, run and cleanup
    https://git.kernel.org/netdev/net-next/c/da548d9ec810
  - [v6,net-next,07/15] selftests: xsk: run one test case per xskxceiver invocation
    https://git.kernel.org/netdev/net-next/c/11d8036a9031
  - [v6,net-next,08/15] selftests: xsk: run the RX and TX endpoints in separate processes
    https://git.kernel.org/netdev/net-next/c/17c26ed3a749
  - [v6,net-next,09/15] selftests: xsk: send UDP over IPv4 or IPv6 between the interface MACs
    https://git.kernel.org/netdev/net-next/c/78ed4d6c087a
  - [v6,net-next,10/15] selftests: xsk: prepare xskxceiver for endpoints on two hosts
    https://git.kernel.org/netdev/net-next/c/48b98ca9098a
  - [v6,net-next,11/15] selftests: xsk: wait up to --timeout for the RX stats and a busy bind
    https://git.kernel.org/netdev/net-next/c/2bdba05876a2
  - [v6,net-next,12/15] selftests: xsk: list the endpoint roles of the test cases
    https://git.kernel.org/netdev/net-next/c/e7f1e960a25c
  - [v6,net-next,13/15] selftests: drv-net: rename nsim_test to sw_test
    https://git.kernel.org/netdev/net-next/c/4a8b57fed52a
  - [v6,net-next,14/15] selftests: drv-net: decouple local link setup from netdevsim
    https://git.kernel.org/netdev/net-next/c/72530842fd1e
  - [v6,net-next,15/15] selftests: drv-net: run the AF_XDP tests over veth or a NIC
    https://git.kernel.org/netdev/net-next/c/4c810fcd484d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


