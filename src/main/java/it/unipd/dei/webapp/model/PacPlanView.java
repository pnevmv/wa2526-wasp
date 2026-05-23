package it.unipd.dei.webapp.model;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.UUID;

public class PacPlanView {

    private static final DateTimeFormatter MONTH_YEAR = DateTimeFormatter.ofPattern("MMM yyyy");

    private final UUID id;
    private final String assetName;
    private final boolean active;
    private final String startedLabel;
    private final String monthlyStr;
    private final String targetStr;
    private final String savedStr;
    private final String pctDisplay;
    private final int progressPctInt;
    private final BigDecimal monthlyAmount;
    private final BigDecimal targetAmount;
    private final LocalDate startDate;

    public PacPlanView(PacPlan plan, LocalDate today) {
        this.id            = plan.getId();
        this.assetName     = plan.getAssetName();
        this.active        = plan.isActive();
        this.monthlyAmount = plan.getMonthlyAmount();
        this.targetAmount  = plan.getTargetAmount();
        this.startDate     = plan.getStartDate();

        this.startedLabel = plan.getStartDate() != null
                ? plan.getStartDate().format(MONTH_YEAR) : "—";

        long monthsSince = plan.getStartDate() != null
                ? Math.max(0, ChronoUnit.MONTHS.between(plan.getStartDate(), today)) : 0;

        BigDecimal saved = plan.getMonthlyAmount() != null
                ? plan.getMonthlyAmount().multiply(BigDecimal.valueOf(monthsSince))
                : BigDecimal.ZERO;

        BigDecimal target = plan.getTargetAmount() != null
                ? plan.getTargetAmount() : BigDecimal.ZERO;

        BigDecimal pct = BigDecimal.ZERO;
        if (target.signum() > 0) {
            pct = saved.multiply(BigDecimal.valueOf(100))
                    .divide(target, 1, RoundingMode.HALF_UP);
            if (pct.compareTo(BigDecimal.valueOf(100)) > 0) pct = BigDecimal.valueOf(100);
            if (saved.compareTo(target) > 0) saved = target;
        }

        this.monthlyStr     = plan.getMonthlyAmount() != null
                ? String.format("%,.2f", plan.getMonthlyAmount()) : "0.00";
        this.targetStr      = String.format("%,.2f", target);
        this.savedStr       = String.format("%,.2f", saved);
        this.progressPctInt = pct.intValue();

        String pctStr = pct.stripTrailingZeros().toPlainString();
        this.pctDisplay = pctStr.startsWith(".") ? "0" + pctStr : pctStr;
    }

    public UUID getId()             { return id; }
    public String getAssetName()    { return assetName; }
    public boolean isActive()       { return active; }
    public String getStartedLabel() { return startedLabel; }
    public String getMonthlyStr()   { return monthlyStr; }
    public String getTargetStr()    { return targetStr; }
    public String getSavedStr()     { return savedStr; }
    public String getPctDisplay()   { return pctDisplay; }
    public int getProgressPctInt()  { return progressPctInt; }
    public BigDecimal getMonthlyAmount() { return monthlyAmount; }
    public BigDecimal getTargetAmount()  { return targetAmount; }
    public LocalDate getStartDate()      { return startDate; }
}
