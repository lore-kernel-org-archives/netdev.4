Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280985;
	b=3XAyhIU0xuViZ+ObPZV4CYn0Lbrh53cNwLaHJI0S2NKJee4yBnYEYgA7JgIGEy5z3UZ+
	 JJMcRPI1T0+lgOBQvSzlLFDHVMl0vM4037yOAOLG49oWDEwV6OOYl24dew/3O4341fslW
	 hibGzE9YJTRnvLs/PDkZWOqu/e9egB78kHHhXkCPKneP/YvcamJWfB1mXM1wLX0y1Ytv5
	 RB9WPcBFxhZ2hHI80dL51ehFrL6pNeJjWuuA/uXgilyUdf7AfY9LPnxrfA85gG+mfC2Pe
	 ifdyzd0QD4SGqeJiHoF5bMp/YT3jTxuWsFkrNj+5vAQiNH6Wxz8yyVaJAmK04BPwr6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280985;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IWSOR5HL3Pld39l9dhfp6botkMasZbhhrPkkguHLeU4=;
	b=uRN9FLQ83zvMbJel1Dfh8urDqt8aIMXG1RMyB/KYwGLdqmc+g3jOb8Z0uyo2fnOMS5pS
	 JzCiz8jiIizKGTOSycGC0TuPpguCHu68ds5v2S75mtu3uBWXSl8B5qM85WOHCWFaxxwH3
	 Wlxyggu6fcwU1oUPicE0D7ZhLCkvg7z/5XNvr7pXCqEhv4lRVHHtRHJZa6sXK8+ErgopF
	 xvfAZn/rtZiZwV8QpMsEAS99KH6YqLGq62iyFRv8gPD8Rbt6evSn5ysCYjhiMRaC7bFhw
	 9IDtBvJv6etsXt+lTjCCj0eozXIhx19YbY2nHOiCBF6prJAz4ODeobzg37q+Y2QfJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNJ54jGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0B3606A31F;
	Mon, 14 Dec 2026 20:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNJ54jGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035FC1F00936;
	Mon, 14 Dec 2026 20:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280985;
	bh=IWSOR5HL3Pld39l9dhfp6botkMasZbhhrPkkguHLeU4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XNJ54jGxEawFBRP0NzRGmTgtPuRbQ62Sqh4IAmvKzQzztF9Rzb+6NmU7FqQJdoyOK
	 PXpQqgtAMXHWN9tGaCTixDUzZzdxaYKDb4pEmGpdtzjTnyJhWfLXIBaOlTMAFuROIv
	 +K9NZ62daNTrYhndwMAdI6HUOFQLewiizPdifov65sMS/l3DkQwVVwL3XRRqESK4es
	 Etf6Rfoxq2nmaXSmNvIdHws08yeCV3oPXrzYl9RuQH7BJbms/Ct0FtwQX6hnJHzTJ0
	 qdajt/4s0vOY/iWlwHey0aipaziz2JilaMhWvdEZcxM2kdPffyiCG6b/W+EKeHjsII
	 d8jIxkDIhn0fA==
Subject: Re: [PATCH net-next v3 1/8] dt-bindings: net: qcom,ipq9574-ppe: Add
 IPQ5332 support
From: netdev-bot+sashiko@kernel.org
To: mail@tk154.de
Cc: netdev@vger.kernel.org, jie.luo@oss.qualcomm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, quic_leiwei@quicinc.com, quic_suruchia@quicinc.com,
 quic_pavir@quicinc.com, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Date: Mon, 14 Dec 2026 20:43:03 +0000
Message-ID: <179728098351.3136.12066268117115432043@kernel.org>
In-Reply-To: <20261210193823.1419650-2-mail@tk154.de>
References: <20261210193823.1419650-2-mail@tk154.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new qcom,ipq5332-ppe `then` block in
  Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml fixes…

--

dt-bindings: net: qcom,ipq9574-ppe: Add IPQ5332 support

This adds a qcom,ipq5332-ppe compatible to the IPQ9574 PPE binding. It
adds per-SoC constraints for clocks (a new GCC sleep clock on IPQ5332),
interconnect paths, EDMA interrupt counts and ring names, and port
numbers. IPQ5332 gets four interconnect paths and 49 EDMA interrupts.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> index 96e9b9420892b..f3708a33ce47f 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml

[ ... ]

> @@ -233,6 +245,49 @@ required:
>  
>  allOf:
>    - $ref: ethernet-switch.yaml
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,ipq5332-ppe
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 5
> +        clock-names:
> +          minItems: 5
> +        interconnects:
> +          items:
> +            - description: Bus interconnect path leading to PPE switch core function
> +            - description: Bus interconnect path leading to PPE register access
> +            - description: Bus interconnect path leading to QoS generation
> +            - description: Bus interconnect path leading to timeout reference
> +        interconnect-names:
> +          items:
> +            - const: ppe
> +            - const: ppe_cfg
> +            - const: qos_gen
> +            - const: timeout_ref

[Severity: Medium]
Does this list leave out the path EDMA uses to reach DDR on IPQ5332?

None of these four entries goes from the NSS NoC to system memory. On
IPQ9574 the same binding requires three such paths for EDMA traffic:
nssnoc_memnoc, memnoc_nssnoc and memnoc_nssnoc_1.

IPQ5332 has no MEM_NOC link. include/dt-bindings/interconnect/qcom,ipq5332.h
defines no MEM_NOC IDs. In icc_ipq5332_hws in drivers/clk/qcom/gcc-ipq5332.c,
the only NSSNOC links to the system NoC are these:

    { MASTER_NSSNOC_SNOC_0, SLAVE_NSSNOC_SNOC_0, GCC_NSSNOC_SNOC_CLK },
    { MASTER_NSSNOC_SNOC_1, SLAVE_NSSNOC_SNOC_1, GCC_NSSNOC_SNOC_1_CLK },

gcc_nssnoc_snoc_clk and gcc_nssnoc_snoc_1_clk are plain clk_branch2_ops
gates. They have only CLK_SET_RATE_PARENT set, not CLK_IS_CRITICAL. No
DTS under arch/arm64/boot/dts/qcom enables them, and there is no IPQ5332
nsscc driver that would keep them on.

Since the items list is fixed at four entries, a DTS that adds the
NSSNOC->SNOC paths would fail dt_binding_check. Later in the series, the
driver patch "net: ethernet: qualcomm: ppe: Add platform support for
IPQ5332" follows the binding. ipq5332_ppe_icc_data in
drivers/net/ethernet/qualcomm/ppe/ppe.c requests only ppe, ppe_cfg,
qos_gen and timeout_ref.

If EDMA descriptor and packet DMA on IPQ5332 does go through
NSSNOC->SNOC, nothing votes for those gates. clk_disable_unused or icc
sync_state could then turn them off. Would the TX/RX rings then stop
advancing, with no error that points to the cause?

I couldn't confirm the SoC topology from the code alone. The existing
IPQ5424 binding has a similar GCC topology with no SNOC path. However,
there is no IPQ5424 PPE DTS node in the tree to show that the path is
not needed.

The commit message says:

    IPQ5332 uses the same PPE architecture as IPQ9574, but has two front
    panel ports instead of six and four interconnect paths instead of seven.

Is the count of four based on IPQ5332 documentation? It looks like the
three IPQ9574 memnoc paths were dropped without adding an IPQ5332
equivalent.

> +        ethernet-dma:
> +          properties:
> +            interrupts:
> +              maxItems: 49

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210193823.1419650-1-mail%40tk154.de
