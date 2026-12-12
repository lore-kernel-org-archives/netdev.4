Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084667;
	b=Ce9B5KjTiLuXHFp7jpnhNc44DwHnH9l9rh15Q3cWqIY+lHz2bUHbgcI/Yzc42SttL8lb
	 CPuGrpuOKEXBciiguVBr7Sf2srkk/dEVwAJ2oOaH1l/EOshzjux6wEji7Ulc+TVhM9QoS
	 c7+2aP6D5PUG5xUOg9U9xT11jzb38+YazVaoLFF72zqdgA7yp9dWDXmphfw9+BaZAOEZ7
	 HXkbniQbliDEoU7N0KWESLEtNAq9XsQ8lj9+uWLrxGCFFriemVibGtMSeKDuZycPMqV5K
	 ZifhVGtoJT81LOXIfCyhLjMWDRzgwksZDqY2PrIuZkOIQ2w8etMCrqoY5a5T+QH89Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084667;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/Z6oqsUY7ImQ31F1LftfvB1wtUYJBm22LO9dtqC+dTI=;
	b=S64y0cim98Od+96VHO5eqfs+Eg788LL7ZD9SImQa9J3cJRyzPIYWnmw/s3/KYaMCroYI
	 20SOvvfpf33mXnpFOLUBv4SIvtN8Qo/9Fhw3ejlT1LQSlzVzhWEcKFIojcrfyIk8RvgFE
	 wZ8eEmp9/WIRi29KNUzw3eCUrWKMLLhR59E1l4oqH7nBU4p4Bl9j9NH5F1IZ325zAKhbk
	 85YYRJEgK7EFy+MLS/FN1qx5gzpyonqjSe6sYSmcvjSL7vlb1LgcVT6oqKTNnIjUEt7DW
	 v8nOPqkDnQSmft2eHfJLWt+po0iPwYBgc4+Xw9P7WJM+6fcGH/veB+Iz/W2aNd7CYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcGUWaWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB20D606A338
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 14:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcGUWaWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC221F01564;
	Sat, 12 Dec 2026 14:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084667;
	bh=/Z6oqsUY7ImQ31F1LftfvB1wtUYJBm22LO9dtqC+dTI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HcGUWaWSk5Cy88XySBdeHlqXdJCV2Hsd/CdHLE76nr/EjT+L88wxXfYBJ+0u96ktb
	 9RisVRMvr+QF4U50A1N3QFhzlnWLZcP4fi1oBl6hRa2vt75uRqhCaPcB4s9aCCXif/
	 JeCfdu1ZfQpESllj6u8Mg+8Fa1Lnao3Ks48S3fpksmPUZmF7H4YEpVMQ3CEOlTATI/
	 Zlh5da12IuSXN7JSK+QfhV0H8N0Ipr7GITa1ioEA5qMaN4pAZqkoD2U9GxJkkc5Yvs
	 ElxFhiCiYbkOL9Zs5WMpcrKrZwPXAZDyIs5M/6bm4BQkmvjP73s+iHXOTgZRar0KPO
	 sG7NLXW6nuJMw==
Subject: Re: [PATCH v3 04/11] net/xsc: query HCA capabilities and reset
 function resources
From: netdev-bot+sashiko@kernel.org
To: tianx@yunsilicon.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, leon@kernel.org,
 huangjunxian6@hisilicon.com, weihg@yunsilicon.com, netdev@vger.kernel.org,
 kerneljasonxing@gmail.com
Date: Sat, 12 Dec 2026 14:11:06 +0000
Message-ID: <179708466625.3148.430712742411896847@kernel.org>
In-Reply-To: <20261208120503.692010-5-tianx@yunsilicon.com>
References: <20261208120503.692010-5-tianx@yunsilicon.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xsc_cmd_query_hca_cap()
  (drivers/net/ethernet/yunsilicon/xsc/pci/main.c) sends QUERY_HCA_CAP…
- [Low] net/xsc: unvalidated firmware shift exponents in
  xsc_cmd_query_hca_cap()

--

net/xsc: query HCA capabilities and reset function resources

At probe, this commit queries the HCA capabilities from firmware. These
include the max CQ size, segment counts, QP depth, MAC port, MSI-X range,
PCIe number and PF id. It then issues a function reset so that a rebind
starts from a known state.

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
> index 4dc650f836865..b9ddacc8b9d9a 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h
> @@ -17,7 +17,9 @@ struct xsc_core_device;
>  #define XSC_MAX_NUM_PCIE_INTF		2
>  #define XSC_MAX_PF_NUM_PER_PCIE		8
>  
> -/* hca_cap mbox version */
> +/* hca_cap mbox version; firmware fills msix_base/msix_num only for
> + * requests below V3, so the version must stay under it
> + */
>  #define XSC_CMD_QUERY_HCA_CAP_V1	1

[ ... ]

> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> index 021155962244e..62c0188b54a7f 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> @@ -29,6 +29,61 @@ static int xsc_set_dma_caps(struct pci_dev *pdev)
>  	return err;
>  }
>  
> +static int xsc_cmd_query_hca_cap(struct xsc_core_device *xdev,
> +				 struct xsc_caps *caps)
> +{
> +	struct xsc_cmd_query_hca_cap_mbox_out *out;
> +	struct xsc_cmd_query_hca_cap_mbox_in in;
> +	int err;
> +
> +	out = kzalloc_obj(*out, GFP_KERNEL);
> +	if (!out)
> +		return -ENOMEM;
> +
> +	memset(&in, 0, sizeof(in));
> +	in.hdr.opcode = cpu_to_be16(XSC_CMD_OP_QUERY_HCA_CAP);
> +	in.hdr.ver = cpu_to_be16(XSC_CMD_QUERY_HCA_CAP_V1);
> +	in.cpu_num = cpu_to_be16(num_online_cpus());
> +
> +	err = xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
> +	if (err)
> +		goto err_free;

[ ... ]

> +	caps->log_max_qp_depth = out->hca_cap.log_max_qp_depth;
> +
> +	xdev->pcie_no = out->hca_cap.pcie_no;
> +	xdev->pf_id = out->hca_cap.pf_id;

[Severity: Low]
Is log_max_cq_sz guaranteed to be small enough for this shift?

It is a u8 taken straight from the firmware mailbox, and the shift is
done on a signed int literal. A value of 31 shifts into the sign bit,
and anything of 32 or more is an out of range shift. Both are
undefined behavior and UBSAN will flag them. The result then lands in
the u32 caps->max_cqes.

log_max_qp_depth is stored a few lines below with no range check
either.

Later in the series, xsc_eth_build_queue_param() uses both values, and
its clamping does not cover these cases:

  - BIT(xdev->caps.log_max_qp_depth) is evaluated before the
    min_t(u32, ...) clamp. On 64-bit, values 32..63 truncate to 0, and
    larger values are again an out of range shift.
  - min_t(int, XSC_RQCQ_ELE_NUM, xdev->caps.max_cqes) and the
    XSC_SQCQ_ELE_NUM variant compare as signed. A max_cqes of
    0x80000000 becomes INT_MIN and slips under the upper clamp, so the
    queue sizing that follows is computed from a bogus depth.

This only triggers with firmware that reports values outside what the
hardware supports. It is a robustness issue, not a security one.

Still, if the firmware never reports more than 15 here, as the reply
to v2 suggested, could xsc_cmd_query_hca_cap() reject anything above a
sane maximum and fail the probe? Could it also use 1U << or BIT() for
the shift? What upper bound does the hardware actually support for
these two fields?

[Severity: Medium]
Can pcie_no and pf_id be trusted from a V1 reply?

In struct xsc_hca_cap, both fields sit in the V4 part of the layout,
after the V1 fields and the V2/V3 padding:

drivers/net/ethernet/yunsilicon/xsc/common/xsc_cmd.h:struct xsc_hca_cap {
    ...
	/* V1 */
	__be64		max_mr_size;
	__be16		max_cmd_in_len;
	__be16		max_cmd_out_len;
	u8		rsvd_v2_v3[36];
	/* V4 */
	__be16		vf_funcid_base[XSC_MAX_NUM_PCIE_INTF][XSC_MAX_PF_NUM_PER_PCIE];
	...
	u8		pcie_no;
	u8		pf_id;
    ...
}

The comment this patch adds on XSC_CMD_QUERY_HCA_CAP_V1 says the
firmware decides what to fill based on the request version. That is why
the request is pinned to V1.

If the firmware fills only the V1-era fields for a V1 request, these two
reads would return zero or stale mailbox contents, and nothing would flag
it as an error. struct xsc_outbox_hdr has a ver field, but
xsc_cmd_query_hca_cap() never checks it before using the V4 fields.

Later in the series, these values are written back to the device in
xsc_eth_open_qp_sq():

drivers/net/ethernet/yunsilicon/xsc/net/main.c:xsc_eth_open_qp_sq() {
    ...
	modify_in->req.qp_out_port = xdev->pf_id;
	modify_in->pcie_no = xdev->pcie_no;
    ...
}

On any function other than PCIe 0 / PF 0, could the raw TX QP then be
set up for the wrong PCIe interface or output port?

Does the firmware fill the V4 region for V1 requests? If it does not, would
it make sense to check out->hdr.ver here, or to get these two values
another way?

> +
> +	kfree(out);
> +	return 0;
> +err_free:
> +	kfree(out);
> +	return err;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120454.692010-1-tianx%40yunsilicon.com
