Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=20.188.111.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806863;
	b=I9fbNnTpiFqmQeRJiRZwCGvbB6JURHkOyP1xYtXItn6r0j2HF7DD4pQfpsTwTXz5o5kx
	 VaQFPcqPOp6ubM3kCzooWaxFt6wNOHVhnVhFom968szKccW7f0b9Iock4y5R5rKsZN9TH
	 oh2qqYvXFYByDNccdudIo4YCK33/M+JOU4OUXfDlqVK9GoXDFPI2t/9IB6zDbp1ernt4b
	 DoPjM+G00dn5XRrokGeXOsRzMN59rhoQnfyXw0Zw+joSqrRY7rE68q44PTIppUZtHCayb
	 bDoi1bT218nA7XaRL4RSuoSPJzQ2dEay8GARrUM+CLYH0UOYXxjiwZml5cu24pvy5gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806863;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Jjl50vBFbK222tH/pvtaoVBUKXiJ3RHkM9emZ+KePfw=;
	b=UuATN6inn9+bG6IeoLrqwmTt/5guL1dPJLtwTj9S4PB7H5M9LUnpMjyiQb/wtNRgcoRN
	 Yrbrz4FB9T7yWmYxBkO0NtP2/qh5u8vbpjVm+ylDH1FIb9NAETfYHhwSwuoUKax+Jsuh6
	 WSOTwAaWhSldzX/DdrGvUSJg4Wlia/tVyONaRo8l8gdAbS2TmDHBJXgWbCJzubHf0IFtJ
	 /1uXQMyIeayGQqI8OhV4FOQsZ4GFNMS+CBhlbZWCvXC70NkMgBLwTU02aSf39vmdDDSQg
	 q4UoTAYIckojhnDElAYdfgDjNKFDJqwjdpiggIHtw3oX3Ib3Q0DQMwXSuEZZVPNOccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=20.188.111.126
Received: from azure-sdnproxy.icoremail.net (l-sdnproxy.icoremail.net [20.188.111.126])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C5CF606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 12:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEBG7ZkSnTdrOWECAA--.7401S2;
	Fri, 01 Jan 2027 20:33:56 +0800 (CST)
From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
To: razor@blackwall.org
Cc: idosch@nvidia.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	teel4res@gmail.com,
	pabeni@redhat.com,
	kuba@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	bridge@lists.linux.dev,
	willemb@google.com
Subject: Re: [PATCH net] net: bridge: use RTM_NEWLINK for VLAN membership notifications
Date: Fri,  1 Jan 2027 20:33:18 +0800
Message-Id: <20270101123318.2955220-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <876e5563-016c-4b45-967b-33687a233ede@blackwall.org>
References: <20261231-bridge-vlan-notify-v1-1-f6ec739fe2cd@ncti-gba.cn> <876e5563-016c-4b45-967b-33687a233ede@blackwall.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:MgGowEBG7ZkSnTdrOWECAA--.7401S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYG7k0a2IF6w4kM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1j
	6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr
	1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2AIxVAIcxkEcVAq07x20xvE
	ncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I
	8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxG
	xcIEc7CjxVA2Y2ka0xkIwI1lc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxAqzxv26x
	kF7I0En4kS14v26r1q6r43MxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5HOJ7UUUUU=
	=
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMAAms2BWwY6QABsG

Hi Nikolay,

Thanks for pointing out the UAPI issue.

I overlooked the fact that existing userspace may rely on these
notification types. Changing them could break compatibility.

I'll drop this change.

Thanks,
Zeng Wenzheng

